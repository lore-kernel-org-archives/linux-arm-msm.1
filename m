Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489956;
	b=d0fsUVrAD5hUqkN83cX/aMIRAQcJLfhcaLfCRcRojPiztX5CQEnKoPLigIL/VgUd2cOi
	 jMne67EuHMilsGZNp9aOPGdvw3ukANngRMW4C9ufOGZmBhM8d+Xqxlw1FCXDNUB0l1vj9
	 RhZVVNv8sPdsT/E/7+gyblfcRx0VY8j4zBupoMQEuVhpS1FwlNI93vzFZKQmnuFqdJIkO
	 T7CZ5g07RvV9elxBgvGUICY5uQki1inVU7gQMWmPzhl/j82kTyP0KTRKVNHY2o5f0BUGs
	 zqBTgn8HoAPfw98+y3fBa4q82YfrR1lZ0yBHbyZG45G1Yi/fXYrJOUVgQjolJDdPQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
	b=4uXGH5T+644R4gWl6+qo5QGhc4nMn8RvoivjNmPY+QBJuDXdkJbkjtWmxQ2apT0dL9GF
	 lWeJOpjR02K9pZd5l9OP9d3e7O+hMoax6v9kLfEmHovCOICEFPlQGjLR9/Th2fR1MI4c6
	 36Un0v8NvOYR6WkbDXohfQfP4mMr0x4IUYLR2zQg47BBj4BSt65cJxyD3MMCDvanCD1QU
	 ydQqKl2hWKvKLz8PTqUs97iVoqfrf0ulfhKJ3HxT9fp47u47dqPSu+KKjHhLGziV+41/e
	 xjSVjf+9PJYj3OygqtwFgaBqnbR0PdYSNHiUaTcnM2QPqhl5nsExAErArPKUyqDTR0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pONH5PoW;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB3F606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CB3F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pONH5PoW
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55eaf398dd6so2875921cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489955; x=1798094755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
        b=pONH5PoWg94gSAP/03yk9CJ6zHDCHLFqGVv/hZqHxYIQfRrYg0ayIC5Xr0awmLWrT1
         Ij+aP0cUxfjmL76sKDGiydmfKDEuteTNcJi0Sni+P2OdknjGQdLyoQpcD4mckeQ1aZCD
         dY3Xx7vbhVV8EVQNKt/PSaN8xnkyX2mOaamKKKseYV9z8N3ojtc30VdxqbTtL9eVAlhM
         yNmCg9lF9Oe5x4ZZliYHszOFVIrmwp3KatPApsvHNxW2unUxMIoRZsJ2sZ2JNGqHBeNw
         zUoWIEfwsRr9H3BkNLY8uySJeMPkB+LjXDEbsi58Xpz2pDtj1FdXalyMbJwjJBcXlMBi
         jGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489955; x=1798094755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/PCyoMRNX8zX1Q9fWPWo3J5FZkX3/J5633F04zV21Q=;
        b=HnUVnIhj6QmhRKskmOi4AO1DRxnQwufuBu2PGnzev+dltibetYJLnc4YDrFd5TxjZ2
         W9eMbfd5ObfOhDFVP1wYHB55/9wzRvU6YD2AaSATnIhdhmvL4oHKvi7WEvNo6JHoqjFB
         pWF/WNDCc80JkIaK4aFJKxyYv7HsmrgS5dvwxJSOOfzNtByD1wVAFyohCDyyPxcwIdMu
         It/Cgi06S/YeTFnflqnrN+vqwIHdLEcbHGxfGbwpE3rKBkBiwUvBnY6XXGLyKG6JO5H0
         31o9m0O7D5MiJsjUfXM2VI8y/r9E8WEIdSJcbF3//i6b78cddgmpuARw+Fwe9QCxvbZE
         /n+A==
X-Forwarded-Encrypted: i=1; AL+hErGL0yrkX2gemds0op0w1/4M+OMjnJQ6omG4wgzt6Fl+J57xo4spNt3aAYYyhLF8iBjASagO5Il00BVJJfEr@vger.kernel.org
X-Gm-Message-State: AB4q+uH25B8ETuJ4ChzmxU1Wbhi34sdMzU6GJJiGKQsrGHZQbvrOWN8W
	MldoYZINerI4QEQo56aLrn2tAHgyWSWt1BOHAlfuyJHG3fi8v9KuzS9/
X-Gm-Gg: AZFdTZdblk0HeFL7oI6HjKna1+GoA8u0W55V4jcQOGqswhtEI2FvxZIs5+9qtj25LYf
	i02PzSFVRYAb0uIpik5asXfa7xXUja/8VGlj+xLUve4etZcyYamTKB6/DJkVOqa8t+yLpMZCtBQ
	zSOcVBUSv2RnSZwLP0+jXUXohoAZL4GEZ2a9TTMBlsoazOd34S73AEAptHfnV7BTFmQm/DEqH9v
	0SZrkcobY6lDD3xb/HYztid9ptEGVnFc+SGx0l2X3pjPbeQ6+6mrgrCvg75fM6bAszzyHqUywph
	i2crpI2MaN9j95D4RfTLnU0QspGWnJXKoXSM3anVogfwbSqVzYf+R2LCNBjkjAytJBTiQ07RKck
	NqWoK5LJR/MoxsD00INkq9/nY4AcD1WQniHONYO27xApUjWjG+jbjUZCff/9mY4sM20fcPTyhPe
	a0/u6hkEQKdwuvl2DoAX9WA6exg/9O3Dq6Yi3eJONuyAK26CZhB81mxhFbbCJpIuix/IjUmzp+1
	pJvVtz+MDBAVe70K9B5cYifAc7rtQRFRa4cemK34ab+sokUIvEJK3izjOK9u4rxx+8GhkkbHuL+
	Hr4WW72vTYokko6qEL76eB9699ZgqoMa9GtELuow7B2Yo1YG0bQNJyN500CxnF4KU20+omFuRVP
	khzufMRU=
X-Received: by 2002:a05:622a:2b44:b0:560:2009:6b1f with SMTP id d75a77b69052e-56050b12943mr10474851cf.72.1797489955391;
        Wed, 16 Dec 2026 22:45:55 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0647sm38024821cf.25.2026.12.16.22.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:55 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: start playback backends first on Q6AFE DP cards
Date: Thu, 17 Dec 2026 11:45:37 +0500
Message-ID: <20261217064538.73952-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

By default DPCM starts q6asm before triggering the playback backend.
Moving the DP port start to trigger then causes an AFE timeout
(-110) on a Xiaomi Pad 6 with a 960-frame period and a 3840-frame
buffer.

Use post-trigger ordering for playback frontends on cards with a
Q6AFE DISPLAY_PORT_RX backend. The mixer can route multiple
frontends to the same DP port.

Fixes: 98a8920e7b07 ("drm/msm/dp: reuse generic HDMI codec implementation")
Link: https://lore.kernel.org/r/20261005161824.36445-1-jean-francois.bobier@laposte.net
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 sound/soc/qcom/common.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..93a269679b5e 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -279,7 +279,8 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 {
 	struct device *dev = card->dev;
 	struct snd_soc_dai_link *link;
-	int ret, num_links;
+	bool has_q6afe_dp = false;
+	int ret, num_links, i;
 
 	ret = snd_soc_of_parse_card_name(card, "model");
 	if (ret == 0 && !card->name)
@@ -354,9 +355,22 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 		if (ret)
 			return ret;
 
+		if (link->no_pcm && link->id == DISPLAY_PORT_RX &&
+		    of_device_is_compatible(link->cpus->of_node, "qcom,q6afe-dais"))
+			has_q6afe_dp = true;
+
 		link++;
 	}
 
+	/* Start the DP port before q6asm feeds it from a playback frontend. */
+	if (has_q6afe_dp) {
+		for_each_card_prelinks(card, i, link) {
+			if (link->dynamic)
+				link->trigger[SNDRV_PCM_STREAM_PLAYBACK] =
+					SND_SOC_DPCM_TRIGGER_POST;
+		}
+	}
+
 	if (!card->dapm_widgets) {
 		card->dapm_widgets = qcom_jack_snd_widgets;
 		card->num_dapm_widgets = ARRAY_SIZE(qcom_jack_snd_widgets);
