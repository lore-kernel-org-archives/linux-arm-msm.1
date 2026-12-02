Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252617;
	b=0fN1otC7gX1ynQnryJB3bhWQgzTgDtzF2tPibmTx1Ay6mehNitScCCrT0SI/LQAxNZUO
	 rHXElZ1L2ZtlQnXbjaI4B622bXTGS1c6fTCUdWyvgbREdFbGPAvmM+v4ey+P9E9qUzvoo
	 ekEs/byxqU6/XwR7kjOuXeGW0phs+2ADIcL2bmh5N8dVuzsq7UPbnqq2xHOOzXUUtThRl
	 +fVcxV/MKqmwjCAOni5QlhovMlLxQREq92Mt4WlyAUIZdnBlSqLy0TDBBuwJdrq2Cq5KQ
	 c3ZdTQrjJlo1ntKdFZPWYmTS67lDNWs2QyRzIKlCbIXbyrz5qrXybBPAZxtsURoXJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
	b=2tish+TjFS3hMYYN+0BMHwTKKXqvgLBHJYbOlv+FOrzVJzd2okTV/uxpoQln7pQeyncC
	 6D5gRl4zKiHTNdvP3zL3wmVTaJAVj36MUvnMnE/4vrn+9xX5Eeo654phexGjcBQtu36kw
	 aWu+49dqXqUdgE/E0MDNUqIzn5BCzVQOY3H9OkykUYowAZepB69GGEbiOYgkPd6aWrGQ3
	 tuOiMZSQpyKyn5XIziG3Bu1xVNHAxoWGs0sdyzjXjjabdZ5WmuK2a3oYrXWjg8iIs5x06
	 DRgRFPYWDNqq9QCO0ZoYD+cF3VUPvwKvs8RrwZJnsn0WwSRDQ0i8nP/XkCct5lbzMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mErs/IHi";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0C3606A69E
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 23:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0C3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mErs/IHi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492690dd5daso10580147f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252615; x=1796857415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=mErs/IHixZZHMeEDEQuKXj9u3nSB/lMf5V/Py8MZibV51DZdHv/x5KbM28rtiAB7m7
         R2STcmcD7lXPWsdi9RfvL3P1SRRQz3xIMdqEOF0vxcGfD1/klG7CYg3TPVzlhhHPceYL
         tznC+F2tcW438XLNhnljomQbAWOFQitTyrgVUdOc8wzmbPnCTvlMfaCivcaIWn50LfGX
         8bE3EoFahRhg6dwb7izq6L91J49Z8u0xwnvT3lvQU9F00TWTKGL6KBS37nmH85ENNQAK
         UScZQx/zF/rF/ipBl+XkjGn2kdNvjZ2IALoiVAhCBSR1vzZ/rS2uchTVWDpZBJ/BXHe0
         0g9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252615; x=1796857415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=eiyIhvrVsxNPece1mOq55er98HaF1tqNgqKKwIMrCEKCTX3RpuUTI6ZPgGLpuer1W4
         etdwJ0VU143wmOmdsXDl7NsYMllLVXOrpM9FhQX8pqpTbTgcoO/PfJn69WS/k97nrdnP
         1FuLq2JFwr3c75TM7w0UcmCgZTS1vDvF9B4g2f11HA7glpwpUItRZCCmbWFy8ADDfNvt
         vscKP2vl3nSWlYvVZL5AxrNz4307rJOuXBu1moIvfejqwxi1lPxLDCaIUgmWzH74Fg94
         6JRptmU82EiRFALOfq1NIkNB2gGXK07t7v3OfunQRDKHqhbFBn/m5/bIXHZT6ses6pdb
         MUhA==
X-Forwarded-Encrypted: i=1; AL+hErEuGHekGJQ5UGCg7483WAKCy6NNzJZAGjmjh4iBhtgbDeT2MkKxKCBBsXo8yQ2x5zF8JNdZ1bIx1+3Mkazx@vger.kernel.org
X-Gm-Message-State: APuU4Z+zdGAw+A/L2ezTK0jjNL5qD24lX9ONtIjK0tzfvAvLU1OWhc3m
	X2+5qwQw5RjfAnSvkJ3v6x2uVJUTt4SaR0T/6zv3cw2Uj5E5nb92V7Ux
X-Gm-Gg: AZFdTZeILg/2MrocVAdpE66yO8hg4C7+4nr+T0E5vZxOfjYlwilIM1Sb7cpjJ/QEeHP
	HlhHuCsS5VJkSMsAIpQvVpn9D3ZD891K3H2QdnFed2qC2Cf1G88rKZQZYXRI+OUjCLWPy4j1qes
	sghEiuU96Ovd+xhz++OOfwNdjO5oOT6TaWL1iv5F/FcYQSJhydolZwZx2Bg9p/ULf5YC0CPw+Mc
	M6JhriqtdFTjnkJGPh8JvSWuYK6DQ6hSodCRO1g3Byo+yrus+1W5dHPfNGev6zGLaf65d7d7jLB
	0suDaSejUsQfSVoqX7uM5jm1ZoY4hEWQAVCYYUcPXxoAxmsurITYx48z6oa8H6kT1DoENYSBenw
	8R8xmObf1J4p8VemSUrF1e9uH/oR3UL5kFejA6y+EzuWRMhcaBLHGTXOawhdZdCZDKh8N3rsjn8
	2b+HmmgJI85vTfpPU6bdNgkvYbFsPsenrDkFeFs/WdGO/wTMnsAWeZUHhSOxhpNY5ecCICM1ar4
	nDswQrUMdav1rXuwagYRWyX99+1y92enzmIokGtgeOTRfOof5mZSXX6PAUlTKUNTubfaJud9DT2
	vKXGTNqbzFI/UZ7zgCEqHDdZoCa74HKP3EhrrAHk
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4abb514607bmr79409062f8f.57.1796252614936;
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 5/5] media: ccs: Apply rule-based manufacturer register blocks at stream start
Date: Thu,  3 Dec 2026 00:03:02 +0100
Message-ID: <6d953564d6a05776da4513e7fdbfdaf4132d06c9.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

The static data rule based blocks were parsed but never used. Before
streaming, write the base manufacturer register set again (undoing any
earlier rule) and then the manufacturer registers of each sensor and
module rule whose if-rules all match the current register values, e.g.
binning_mode, which is already written at that point. This lets one
static file carry settings that depend on the readout mode.

Tested on a Xiaomi Mi A2 (Sony IMX376) with a static file whose base set
is the 2x2 binned mode and whose rule on binning_mode 0 holds the full
resolution deltas: both 2592x1940 and 5184x3880 stream correctly from the
same file. Without the rule application full resolution output is corrupt.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index acea07d90..db98590c1 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -1620,6 +1620,72 @@ static int ccs_write_msr_regs(struct ccs_sensor *sensor)
 				   sensor->mdata.num_module_manufacturer_regs);
 }
 
+static int ccs_rule_matches(struct ccs_sensor *sensor,
+			    const struct ccs_rule *rule)
+{
+	for (unsigned int i = 0; i < rule->num_if_rules; i++) {
+		const struct ccs_if_rule *if_rule = &rule->if_rules[i];
+		u32 val;
+		int rval;
+
+		rval = ccs_read_addr_8only(sensor, CCI_REG8(if_rule->addr),
+					   &val);
+		if (rval)
+			return rval;
+
+		if ((val & if_rule->mask) != (if_rule->value & if_rule->mask))
+			return 0;
+	}
+
+	return 1;
+}
+
+static int ccs_apply_rule_list(struct ccs_sensor *sensor,
+			       const struct ccs_rule *rules, size_t num_rules)
+{
+	for (unsigned int i = 0; i < num_rules; i++) {
+		int rval = ccs_rule_matches(sensor, &rules[i]);
+
+		if (rval < 0)
+			return rval;
+		if (!rval)
+			continue;
+
+		rval = ccs_write_data_regs(sensor, rules[i].manufacturer_regs,
+					   rules[i].num_manufacturer_regs);
+		if (rval)
+			return rval;
+	}
+
+	return 0;
+}
+
+/*
+ * Apply the manufacturer-specific registers of the matching rule based
+ * blocks. The conditions refer to registers that are already set for this
+ * stream (e.g. binning_mode). The base set is written first, undoing what a
+ * previous stream's rules may have left in the sensor.
+ */
+static int ccs_apply_rules(struct ccs_sensor *sensor)
+{
+	int rval;
+
+	if (!sensor->sdata.num_sensor_rules && !sensor->mdata.num_module_rules)
+		return 0;
+
+	rval = ccs_write_msr_regs(sensor);
+	if (rval)
+		return rval;
+
+	rval = ccs_apply_rule_list(sensor, sensor->sdata.sensor_rules,
+				   sensor->sdata.num_sensor_rules);
+	if (rval)
+		return rval;
+
+	return ccs_apply_rule_list(sensor, sensor->mdata.module_rules,
+				   sensor->mdata.num_module_rules);
+}
+
 static int ccs_update_phy_ctrl(struct ccs_sensor *sensor)
 {
 	struct i2c_client *client = v4l2_get_subdevdata(&sensor->src->sd);
@@ -1993,6 +2059,12 @@ static int ccs_enable_streams(struct v4l2_subdev *subdev,
 			goto err_pm_put;
 	}
 
+	rval = ccs_apply_rules(sensor);
+	if (rval) {
+		dev_err(&client->dev, "applying rules failed (%d)\n", rval);
+		goto err_pm_put;
+	}
+
 	rval = ccs_call_quirk(sensor, pre_streamon);
 	if (rval) {
 		dev_err(&client->dev, "pre_streamon quirks failed\n");
-- 
2.56.1

