Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232702;
	b=oxLsX+/bgXmkZ9xWR01QSTFfrkdOEhUYWOErTUNY4XtInvk9FSMdFUXDhZCv9O/va8Jd
	 rD0v6S4IlIplP0x7N3JHfdXXdUu4wL+0LxzHZPBrIp7bhe0u370XhsPGkbfD4f5FDLFub
	 O5Kubt/ZoWrhewHvpiDD/NhW+2ceZRo4kusHSe3HXlTWKDqnSOevX1S0LlQ+uXleu2PLM
	 T93wmcp5ikjzgmj7mR+KiaIXnz9FYJ/DuZ1dU9vHB3JlZY1G1Y9A4zblVbPeU/JPZxp4N
	 WrNgWsitd6ZD2Q+Gmm4odtyrHIMI4eEaNpchs5QmjRmTOiE1Nei+C7P1vrCe20OnJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
	b=w2fVeUI+mii3KJGLpfLaG9wzaxfSPmq9wd/yq7UZXIZq7j2z8KdrYrN8dnx6qr6mNPMD
	 ded1fmiq4aMnWNunwk26iwNLG5eRI7/qrCGmTTTDvxiAGOxazq0UKZYhQJJv4qA0p9O2Y
	 oOLlaKIFpahpbxRPq3HXJnZAH7tojQBKmF5nvg9jVB5gi8Rx1JMRWwcgim2AxnaR/EE+V
	 F+6In/RovQZ2u1Dd5auwFsbOOshi7Wx136W8Eihb7i8hThg5i6xfgr5a2oQylYZ5AbuTV
	 41SRfe3b6uzN0ms7/b7f7MgtbX0xOcYcnpNubdRHhu6OuMyTG+Ijhm7cbKkD6QSnXlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pQ/5TTA8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILONn4gd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2573606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2573606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ/5TTA8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILONn4gd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f7fS174255
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:18:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vVg45lveuLGuvpwfCVEnh0
	4bmYxDDIuSZeXgfkHTk40=; b=pQ/5TTA8GKQFM5cXmfKztXs0+2DwIWTSE3uh9P
	4nkTqj3s4PbzCKPLigxXe8OFfSBxpsuZzWH6+C1icqCe9OFS7b1cf7lmqcJtqwx6
	jiiJwjPpcwoRBxTdWHvg2FA191Iwp6sHjmayr6dIE14wkL9+wqo/k+l20YOySQ+Z
	ZewK+khrL/2BWq3vwSv9EhFQB0gpL5RoZLmftBU0Ackrp4TnFI+38aHq/HfPR7OQ
	AtXdkXo7hFriYNcdnRXWgXQrYLDHV5nY6Wuk4sXr+WJNv5g0NdOsf+bV0ACU91R7
	9PwA+wHZ6blqXAArZIuCjHsNbLAIA4xO4O7D/c8NRfIjGSDw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkvtgd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:18:19 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so3822154eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 23:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797232699; x=1797837499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
        b=ILONn4gdxKvOISNOPuotthaNp/o48LIc3cUaViExAsDhtnUvCeqVnXmdSyO+iTOxCj
         MUz0q475zVMQp4zEvAx1uswGqMrI+A1MJYkbNLcGef+rnlD0rWF+qkh2FPwH1TqPxAtd
         fmOljHYQgQSCrqq+J+DZa/WeyqMbmKLVBOGGufjzRClp4FwCekaw3X+Xwb4bDd4MqueE
         SFseZZGRj7lRjfxqIbi+NWhxygpJJXpwT+baDZzHrsB+So27o3nOBZukTEDohS8Cr2w2
         SIpIwb/4Xe6mXtg7czwQifeQ2b2J+Qm0wFr4HU0h8FWRXzRabpqRKgOqK2CtoL9I5/m+
         1PZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232699; x=1797837499;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vVg45lveuLGuvpwfCVEnh04bmYxDDIuSZeXgfkHTk40=;
        b=ImK00U9zZ8JIEJ2W+9kWPLqv2kjj9yZF/D0RN9tp5W7mBE9KlIZQ45BEy2d0eegk7O
         84o/5YSb7qWPQzLS2qxXkeK2a9vkCuPxEuNEFMUrA/YgRG4X6zDdL2HjCPd/XcmOv2am
         34E9WeUIHu11AGODYeuZtpwDwmTAL9ImRkR5amyNeh7tyfKEAOzfYKxdjypUJf2Gv6wt
         oMLs7gESt3i/KIO3V7pg4AnytrR4dOsnsSxXfgiYLN3dZPMq92BtlHns6pj/FfWN+gw+
         WEnB5SxQh6fh9ySgCUJZf7QchF2tE5pjtafJfQHBWBKKhXzV9DjuSkHKF3S7pBV7gOLD
         Y3jQ==
X-Forwarded-Encrypted: i=1; AL+hErH84ssdK5sT08MAKQA8UbK27K2Y4wQWYwEAeH+s+NPJkjcTsGFEkaOR44Iy+zkJG5WJDizno67dZ1igjwSq@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ1rXZumXDdyJBl8M4tWVAVxJDFE99YlJb21lrlHPhWBu9aCl3
	YzpKKFU4KjCdkGI6HxU82PDxwID/BRI96NGjkrTEymOXFVk1srgMreh3DLltD2FU7Jt16ykBtuq
	rW4BrwTW6qiXXToyOM8wTV20fRI6HDLC70bNGhLijxJvPdYyDI7vCWq9XrGpRkAEZeIBn
X-Gm-Gg: AZFdTZeoQ2MH+EZUkApMnyC6yuELuooF414+iiAdI5OIK4tQ/aWMrWSgMtYMHgHo2VT
	jMeIPyTraXdeVVJ6XfOgm11NVSV/eAKPXl0fa79eiFxm1t3DcZzuHWU7ZSTQc6fht6y4YDtAoPS
	zqZT0AaiVOUSPIgvPn6+cNsvGQhcNxsJGpRUzXoB7rnEBw/HsC/V+g3Qj5TH4cQjphakfIhr/P5
	LDF+TQ9hErGqtkHsEqsa28eBcQn0xWBGu6ll5TQKwSt5BAYGnJ/3ywVee5HwjF7IH5466hlwtBe
	6Ha0RZlAChH+io8SfloC3nsKHylnZmNzjWY+caz55k3LnAPnCqhQSqZqnADNxY/fYlOvjCLN3Cj
	mmqjrn1pzC2PWNk4RoV2oQoGhRecs1HjV4XnJhzEOKZI6yw3Rv2/OD3WjBfoj9puXvRxlxg7g52
	mtV0c9T2Ta/hmVjuOe6rVhvRsprPTY38XS/rk6
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5673266eec.6.1797232698826;
        Sun, 13 Dec 2026 23:18:18 -0800 (PST)
X-Received: by 2002:a05:7301:fc0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389f4879bfdmr5673241eec.6.1797232698275;
        Sun, 13 Dec 2026 23:18:18 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:18:17 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 0/2] arm64: qcom: hamoa-advantech-som-db5830: Enable eDP display
Date: Mon, 14 Dec 2026 15:17:05 +0800
Message-ID: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261130-hamoa_come_edp-75c538bf3b11
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX6SfFla30IkCg
 iSKl1eOSfHG+GWwIAfZgxp62jTFKt5CeLy01BaYaMLKng2jg1+N8AekqZzV1P/ejzGQvSKzsumN
 2S89/jUAPFie2KECi3oYmZb430YsJSU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX5k3Uft1HEWeB
 C5IsmBF90PXBSnkI6QU3+d01t9eQvN3uh+/7X+qmQuKOWym9p4X+lpm4aPUj22AKvAmeu4rq/ru
 ymCB6tK0MbBinyRk9GlTJaZUlLS8alqRsNwGHm4Hr3ELndR0xLp4HAE7f6ewzcLxOgJj2Ymn3Nw
 UGZAmb5JLdkLTMkIMbsnEPv2QHcO9ESMNNRf6fFKt2GfmpBdQb8jMNxf7LexDmH41hkIYSMDCvj
 cIiaMF07lnggh+pMcQDsgsmpt1EoyctTSH+eHAPMcaGOFmmKrbO9cLZzfoPxoQz8lpkyMzvK23k
 /IocAU68n1Jqc/jurCPc5y3ckDm/BUfomLsvujRq+lo+tHstVdX8IIgYvOkfOhCZOsDMWgQhiB0
 QDkisGomcjiuvhLC2x4JPO7eD4oKAyGbFYt/iPHZPjTyNqwcW06NaSmQkOdWgH0zVVWvZF12/Kw
 0Y9T7lpF05lDqbAwdlQ==
X-Proofpoint-GUID: nq17REifDI6xTAH1xOnT7vEqmgAHYiHf
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f983b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FArfFA5oTz9Mdx8rLAMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: nq17REifDI6xTAH1xOnT7vEqmgAHYiHf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140028

The Advantech SOM-6820 routes the SoC eDP0 controller (EDP0_TX0/TX1
only) to a Chrontel CH7513 eDP-to-LVDS bridge, which drives the LVDS
port of the COMe connector on the SOM-DB5830 carrier board.

Patch 1 adds the CH7513 panel ID to the list of known eDP panels, so
that it gets the generic delays instead of the conservative defaults.

Patch 2 enables the eDP0 controller and PHY, and adds the panel supply
regulator and the PWM backlight. The backlight uses the PMK8550 PWM
output, which the CH7513 passes through to the LVDS backlight control.

---
Yuanjie Yang (2):
      drm/panel-edp: Add Chrontel CH7513
      arm64: dts: qcom: hamoa-advantech-som-db5830: Enable eDP

 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   | 89 ++++++++++++++++++++++
 drivers/gpu/drm/panel/panel-edp.c                  |  1 +
 2 files changed, 90 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261130-hamoa_come_edp-75c538bf3b11

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
