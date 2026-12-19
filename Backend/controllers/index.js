const { nanoid } = require("nanoid")
const Url = require("../models/url")

async function generateUrl(req, res) {
    try {
        const { url } = req.body;

        if (!url) {
            return res.status(400).json({ msg: "Url Not Provided" });
        }

        const shortId = nanoid(8);
        const newUrl = await Url.create({
            shortId,
            redirectUrl: url,
        });

        return res.status(201).json({
            msg: "URL Created",
            url: newUrl.shortId,
        });
    } catch (error) {
        console.error("generateUrl error:", error);
        return res.status(500).json({ msg: "Internal Server Error" });
    }
}

async function redirectToURL(req, res) {
    try {
        const { id } = req.params;

        const entry = await Url.findOne({ shortId: id });
        if (!entry) {
            return res.status(404).json({ msg: "URL Not Found" });
        }

        const target = /^https?:\/\//i.test(entry.redirectUrl)
            ? entry.redirectUrl
            : `https://${entry.redirectUrl}`;

        return res.redirect(target);
    } catch (error) {
        console.error("redirectToURL error:", error);
        return res.status(500).json({ msg: "Internal Server Error" });
    }
}

module.exports = {
    generateUrl,
    redirectToURL,
}