Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823628;
	b=0uImDwXhhnp7XSGO+vwJZ84lF23SiuCHTpbredpydp2gJp+IsNUDNfL9svnGWPRYTeKH
	 8ttLL+Xao+JU0Qm7XXDpT4DzzuBRBSWEmEwyBkZYKSvvzyEpQAxTAUFFFBMbe4Zs9tttW
	 tcMy+XlZTwFwuZIqfzXLhpmmJ/1jMnk1jmIJEAqsysmgMqTCL4FFEXtH1XYpg5xwbX7+v
	 HTGhJvQ/N9njw2fsjGN+ujMsS6IVSBXj8XqlBTkP0aGOorfmTuWzPBk5N1VhyxHqKhVNJ
	 n3hEO2ANDSTeGgG3aZhsm+3JkwefLjxo3uJKQVc2sY0tE7k8byqIQRxm+4KxIt9ZOFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
	b=tmlD9ymlDBrIKuyqNcEM0S4+R1kB2H61yuITMcfjq7cUlL3oYxQr7H1ShZktyVCC1mXR
	 vaPniDNxtUB1V34PmxHf4qTUGmM0kmk9Xo5YXSliCY+YDQqXY9GYLrLx0oYsR6QfTxWRr
	 0sjlxORtDYugeYHYchmAuofCU9RnsmdPIZsO1+2BhjarAZoUutGUyf4+FGsfKUuIo9RlW
	 n7wPco4fDd8G4QepW8ZIaiH4P0kwi02DgWAxAUNgJCQcPZHZXDA6mo1TWppDDjZA//JPp
	 yqD05sDNDj48oJx4RCBwD5XOStfZLKZrdq/Ku1stLCcr8Oa2rVAtqBrade3D7QiXwUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D0E606A684
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 17:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D0E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56081eabd66so111478541cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 09:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823626; x=1799428426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=gce+NygWjvQBKVl3zFWBbmP55IRhlpCKc9/OqsvEv+y50+g13ZZ2PNsoCWBH4TtUj5
         hOf04XIy7JqpGmOnTgPS9ONH6AeZH4RSim0cS+9Q5u0B3Ys0EVpd+NjA/9gRrJqlC5DY
         Cso69+Ka2RbbzYU7aZnqGGMO5OUjwpSY5wOha7CrPzyzlj2+VjdISLmOI38l+RmaWxOT
         zuCFzjh9uddwhFu74ymBBHhnGd1bejlgj5XXzk0D1Sr7yeJ3qGDrwDh4RHTLCUr3RGYq
         zVIcn9Zp51PawTbtoCw4AWSv+9IwV5ucri6/7sfSt5PfbDrqbOLTdW92AVyqZSQQm8+3
         x9dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823626; x=1799428426;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=VT3u379n3UmMwoYArPIp2BHfnuUODivPZ52bW6XC5a/QYvnzJtoQyw81nOTl8Jwk20
         k7WPcU3qJqMdOtuia+NAITUt50Eww+j+V5tAMwwpD3W7pzagk8v8r64UISdtUO7OOfvg
         um85Ve53eclDTNJ85qQ9Txunv6fTl1kaDYGFfumb20h2S40f5zb/E+qaZsMGVtMEGhDK
         FFrheV7ErwP+2qOilQ3Om/tyYQ3UhtlTJotwUVjwdbii4OfsU+0fv4gjmvIkVT5t42//
         2WomREzuPLBXF+ZR54J1N1/+BHy74my4i402zUky7sIf1zjdFKAeMLmd2hvDdkCAk6Pu
         8i4A==
X-Forwarded-Encrypted: i=1; AL+hErFmNicOAO1iyRe6rMVCdjrWNcA//SS1Fci7dDU1WDrpXsHmImI4u4dasLkmxRfLoHjhBB47j7bgNjc7yAnU@vger.kernel.org
X-Gm-Message-State: AB4q+uHN3YoQjwk9WRkdZZ7d7GF+xbZrjjY6fk7G4++pMY4ANk93EJ2S
	bl+E0ddPi8LbSL4B17vsykZrSXKJxaucmYKBCDnBaTAv8YvwqfEB9JQ+
X-Gm-Gg: AZFdTZfqyh1MnFkEUuZwPu6Vn1pQQgxc3pRJJmfLqE3gb78yBeW3OaztOadZ43XPlGv
	PSI5SzIq1MFZoEWNXRp68/sH7I0JVA+eXL5OXXkrYIv6YUt9h+mjCkPZeTDe9iMDpYV3LLkOwEf
	JmSxqU3kzjxx/PrvwAiLbsJnRHOlW8x9EC53DVkuJb6WLfJcIbIv6RwR8NbsiDvkx/T3/o+uUa4
	XJWuHZPUh8eUpg6oBcW8S07auAo4E7725zb4One43mVGrAGnmJfkG8h3MnmER0L9he5eArG08RZ
	SFmnDj8lD2e2pmOQy0cbAdnrI4vDcB5yJKbFTKanWA/887PciZKpIGqi7xfMPp5TSn6xRNg6TxD
	zAZ/CBj1eB823I77fDtewI9XzFkGESgUz3gxmu2d79SKYj2W3cuo8mwgAZC43osIwohHvbblmXI
	6wS9M0MuD8fe1fva3aTmiqUszcdXSjXghqwYnqS5EVHdmYnTzuYfY2zDbvKPsNbvRCJtReNbvJ6
	TN1QnPMBKirCFmgPv3sY3PFr7b8gQ9OWbUrQqOzZVIGzYhr2Gs1/r4q4eXMQ1z7Rznj0u2fqsOn
	I7H1btMXb7zmFji+vf+Cv3qbpH7+N0agLWxJOVXTITKBRd96XRLdai4=
X-Received: by 2002:ac8:5706:0:b0:562:5994:5d41 with SMTP id d75a77b69052e-56259945dfemr109930081cf.58.1798823626694;
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm272083416d6.2.2027.01.01.09.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Message-ID: <97f401cd60883a7444a00778eaea1377.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:23 +0000
Subject: [PATCH v2 2/2] leds: qcom-wled: add support for PM7325B
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The Motorola Edge 2021 (berlna) drives its display backlight with the
WLED controller integrated in the PM7325B/PM8350B PMIC. The controller
is the same WLED5-class block as in the PM8150L, so add the
qcom,pm7325b-wled compatible to the driver's of_device_id table with
the WLED5 handling, allowing the driver to bind and expose
/sys/class/backlight for the panel.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 drivers/video/backlight/qcom-wled.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736642..49c32b6b30eb 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -1836,6 +1836,7 @@ static const struct of_device_id wled_match_table[] = {
 	{ .compatible = "qcom,pm660l-wled", .data = (void *)4 },
 	{ .compatible = "qcom,pm6150l-wled", .data = (void *)5 },
 	{ .compatible = "qcom,pm8150l-wled", .data = (void *)5 },
+	{ .compatible = "qcom,pm7325b-wled", .data = (void *)5 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, wled_match_table);
--
v2: split the DT binding change into a separate patch (1/2) ahead of this
driver change, per Documentation/devicetree/bindings/submitting-patches.rst.
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

