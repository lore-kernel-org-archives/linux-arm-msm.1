Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816678;
	b=xQzAAZ7ylLo7iBxmvPUU1kcjFpAL3fQsjspiuX/1A6sBJsTZU8dctEleXaz0z6+ndnAk
	 m1GixVYeNsblLQbzgIf0nVXJWKyxN9Rkm57Y4a7iO567JbjHw9Bo9aFO2IoeEDvs1/Pzp
	 whIj2mv4/VYOZ6QBJO1wrLWya0EOkTl84hMPw738ELHU9szd+8R+g+Budvo1b8i35JVDb
	 xQ7C0mg94SHYRySUwYAy1tZuLqmqRawOvPGlIpeG75SLPTCMvuh6HkofweRGwdkqQp469
	 8Z4WKY4DklKOJ1oc8k6xSYV7T4593ZV8C/pqTpr56qh0Y4o8P5EA0H0fIzP4mDsU6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
	b=N0ahwmoi9ClH92kxn8Y1rxbFcLTTDN047cavbPlt3KUfVynhq94Y480wkAJznP35En0s
	 m55Qsm7Zy2/BQli8dfmqZQV05dCV06FXMPh7DYQ7duf1Yhp5NQlnnLL2bnfnd79wo9JDV
	 Hb79gIwBdAf4luXo0ljGgqAkILmZI930qI88eZBIhBqyZbyQW91Hu+lw4YxyJEcvEAb2D
	 IBH8cBWOEFMQAX5pG0ptGpIes+Y3WiFu2oQym9KvA8gzSVnAtH7WzWTmzBddjskzU4ldH
	 Z2Rx6JpMjJdwOwPPUl8grBrG2Q0bw4bTybQT0nEJY48D/+acomDOCCQdT/S0+KFsDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HoAo3r0b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fp9wGXzm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE251606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE251606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HoAo3r0b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fp9wGXzm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhPr1062890
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:44:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=; b=HoAo3r0b+o+3uIZI
	sfAbxEVFVLqLBGtOkU4i55q4h28pfMk8ijYT8o8Hu/J0e8UGQ5tty90hrccK/X1O
	GaRcdH4H28xmrZ3VUaEYm8OLrxzIaYT10zD5EYAh8UesypiMm0KHmm/VDbIJMIAD
	oq/WS6AmrD3QDboEMWx+oYEnpBkp6NSpPLL+zDAR5CVMxcoB/ghPasKKTrag1wtW
	zNOJmHCY5/Z+wTeFD8Whi2mhW5e8NPeKiucHGWzdk51hYbXdwXx53tHTcWDAAVmS
	tk51da1EF3aJWRhOwFBWOy9LDMDCWoRPoyC6QRTkcuMrBwSEGY2NV82Pi+QxTYLI
	Szb5Mw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqr3b7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:44:36 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f016f59024so169383e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816676; x=1797421476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
        b=fp9wGXzmVv6JQcCKGbJ25GzoHDYU0hMgkxETVmJo5IXL1oqnhjWwvizuaCwT0KuXV5
         8fwAMlJ7SixHOPO6DaROPzMUlrTTLOwEegUsy+5Le6og+Fq0G5c9/bH5+0eI1R4QfyZj
         n3OO+3i+5y5yApEyvSchFEBgykZBXIgyjAz/6JbX+2DNX2NzSWaPNEL0x9dcEjz/798S
         M30tilWA4PAeONCdNv2JmpjsYgUGr559ULX22PuWfiAA6P7wb7CcdxG/A3ELWMV4r0PS
         JviNUY2NSu+oZbJhsALV71+69eaSdSBi5l044gOLcZhIv+rkeGT0AHnp51MTXWfoZFYe
         0K/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816676; x=1797421476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GSAOHgUtYRBTJx8UYzF7hnBHuuHH2zm0UUPqSUKyms=;
        b=agvmeWJTcDcNvOPE/RLisHlkYBuehmGbi93fAeSq4OAWvJWkj6HUskR2Zdqz3yWkaB
         BHf1Jkn47HsHuuGMb5ltEOhUCEj613w9QtIjldCoG+zBwskVoXMShEAQYONDY07x4r89
         xO8W+4QM+ULvrdFhQ4m9jxrX1Trr97YYsw2kE9qL8oo3HtaGPvzjaOa2XXqC9q9C12Ax
         x89Zv3sTK2RDpC3Ik1NNltbWC/JthoT/KhHYIJYM4JQlbFkHWnrGF9r5oA8uIuQ3/dSh
         L7YLsUD+A8/mvxEiYHdc5KfWoO7tNnXK7KI8MzI9P8eRTx4OqiGwRbHCX2BGsV6t9ebs
         9fMA==
X-Gm-Message-State: AB4q+uGsSvzAnC0h7Ns1JUIwUD6Hf4M35lumCVxlFqUI1wfX0h436h1a
	rvHbDPKqebcgb28efNY2QLMNmV8IDHJ6l7C2VSRxaPNDUFtLMfpl51sf7AzonHM48gCBuo65ND3
	WNF/Z0G/w3S0hhE3naUEA3a2uIU5Qo5xuP1G2v5cB3Yju4nlDiirUIq44hqqhKD2Kxdnw
X-Gm-Gg: AZFdTZfMnORUa9rLW+C6In4EYTesVPsZUPwv5SQfdHxScC3TiKr+/+fkeN/PagEUrGX
	Uk5aStUeJgivingx59x2vuUcEAdgG6W7nuzbaQ5WZKS2cschkX5OGVOPeMJyyq0na18Ezy9za8X
	wZrcE54MKIlMuwvqNMLvnJ5pUA9xt9J+VHDHfSO3Alf7+J2+Lmkm7rB2i8vaPl+k0CCrWGJK0KD
	z02QzsyotYwpEHSZU6wossDWAAked8yc+RtGvA5aak61AFXi3eRLngs97a8M0HKN4exN6DO0+cD
	uujFJgpLvNxigIoToQQ+KcOINlIg4wcxQenkzRvfU7k0HdUmk2C7sU9DfQSHu8Ujq+Dswgasccr
	s6dUuPsuz14f9PzewOw3ubfsjp8L487d7digXXD0cdrFZV73Wmabn2Do=
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db48fd3b1bmr688468137.20.1796816675686;
        Wed, 09 Dec 2026 03:44:35 -0800 (PST)
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db48fd3b1bmr688454137.20.1796816675045;
        Wed, 09 Dec 2026 03:44:35 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:34 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:22 +0200
Subject: [PATCH 3/3] phy: qcom: qmp-combo: Defer mode switches while DP is
 powered on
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-3-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4228;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=PknPr7c60Ca2Pux1M/yYwO/6ZCyFwc7O2rxM5M4DFMY=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8atdcUDN0H2gKDqKPP85CdeI+BZiXRgWHT1
 mjB36lGOPOJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GgAKCRAbX0TJAJUV
 VntDEAC1uV2TsYue27ypDIPIDdTIucnamHKo8FjwCXH9OIydXUb8zmpNW00URFHzCKRB1Wb0uvN
 3Icz49BxzYrsT8N1deFZTIr1/XESOvHQq3BsLOqyDqOwfdAEKnp8UNSLk9tnBUW1cS6zjXpdxX8
 dzskaSnkGIe0H5hBQeqzenLijqBPSm64JF6IVnuPGYx0QHwAkJgw+N3cRFTwXM7FYK720s15S8n
 exGM4i56aAEQ/3Keg1g7ZaLRjIJy+hqOdcJkfnhCZI/e1BT+mIG9FVyAKAjgf4BicOi4/q6HQh1
 2wLmYL2I4nzXfqB7n7F3V2vMqrQ+R0+ciy/aoaKtFAMyAawTlSIUyl6R17Zs2z4Z+Q0++kXLZWV
 lhDcSsLmtdJyfV6RHzXCW3v7+ZH0xzSb15N+24tQ0b055wRPH3D4ulni9p007H/jVn1Sfm9knDR
 fMaCacosS5k0h9+EdTqcNXIgSEaACIz5A3dWR0QzDAJaTDBhvPmZy0oKLB/m/fL74n5gkj+ntcV
 zUL28vHhBkDhdZJ9/HbI/Za4xqIrcEbik1gIE6KuRDiiDAm9m7eKkAV6TOKD0SarcieiM8jujzp
 a4vFRCU6lKcUaOJyNQ412rQSbV+U+UyyPt8XpFJSh6jzusfk8HkrKwoMsgV38U2fyWVbMAJi6om
 YhI2/HPYYPWIMhA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b193f24 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=7oRZy31-tUYBJ0RT_GYA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX5jTvZlQLOULs
 0vkfOo3Kaanaj2EJLjm4/67fdXsukR9j9MYJc/5P2K0IKhuSYK4Mzk0jO0XdxuW4Ue1hPXj+XUL
 8x/xpQGTPYonAQz5y8toaQ+pLeSgbWk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX2NJVhR/iztMS
 5ydhRJntF4NW/1dbckz1fAWyn+hg/v8R7IDeQxGe3tQywQKSviq9mp09YPMybAK5JkjJD2Ibhlm
 QdzmKQyopARG2tsfPh9br60YZeHqDz0pCDGYvKvITjbLUZRP7mQ52zuPU2eKemlUWgK7MqOIJ5z
 YLaJbXl2jio3K77Fm+2TRyNf0KElerpbDsCrY9wiSwETOCdX0XKU29NSA8pTo5xKRt+/aKgl2JI
 sPUQTbxvDFWlRL6PD6TGP3BID2tZ65A35RSKlCxvREAfIT25hKRmJ+NgbkV+voCrZEZpk+1LCwL
 gTvxHwka6p4Bd13ZPVknmqzbRfooNdDX1lgLEBvDLA+YEHHX42XNyA92V1rPO0VxQyJK7BESzbm
 U4P7goZXfwbNUt6bRo43zI7x6PMb3Bnw7/b5tXZFzATRcSmNBuK3K4Ti5rE3o+hvhLo73eEyBN6
 Xd3p2nKkezSZ68VrSjA==
X-Proofpoint-ORIG-GUID: coEJBxR1jCEXbvYfbcKwY_KU-Zi7r1hQ
X-Proofpoint-GUID: coEJBxR1jCEXbvYfbcKwY_KU-Zi7r1hQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

qmp_combo_typec_mux_set() refuses to switch the QMPPHY mode while the DP
PHY is powered on, but the request is simply dropped. Nothing applies it
once DP gets powered off, so the PHY stays in the mode of the previous
partner.

This happens when a USB-C DP sink is unplugged: the altmode notification
leaving DP mode usually arrives before the DP controller has processed
the HPD low and powered its PHY off. When something gets plugged back in
the PHY is still in the old mode, and if the next notification asks for
that same mode, the switch is skipped altogether as nothing changed.

Remember the requested mode, like it is already done for orientation
changes, and apply both in a single reconfiguration from
qmp_combo_dp_power_off(). Drop the pending mode if the PHY is switched
back to its current mode before that.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 34 ++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 745d2c9810cf..956157cbe387 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2656,6 +2656,8 @@ struct qmp_combo {
 
 	/* Requested while DP was powered on, applied when it is powered off */
 	enum typec_orientation pending_orientation;
+	bool mode_change_pending;
+	enum qmpphy_mode pending_mode;
 };
 
 static void qmp_v3_dp_aux_init(struct qmp_combo *qmp);
@@ -4330,19 +4332,27 @@ static int qmp_combo_dp_power_off(struct phy *phy)
 	qmp->dp_powered_on = false;
 
 	/*
-	 * Apply an orientation change that came in while DP was running,
-	 * unless the PHY got switched to USB4 meanwhile, which has no
-	 * orientation handling and must not be reset under the USB4 router.
+	 * Apply the orientation and mode changes that came in while DP was
+	 * running, with a single PHY reconfiguration. Drop them if the PHY got
+	 * switched to USB4 meanwhile: there is no orientation handling in USB4
+	 * mode and the PHY must not be reset under the USB4 router.
 	 */
-	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE ||
+	    qmp->mode_change_pending) {
+		enum qmpphy_mode mode = qmp->qmpphy_mode;
+
 		if (!qmp->usb4_init_count) {
-			qmp->orientation = qmp->pending_orientation;
+			if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE)
+				qmp->orientation = qmp->pending_orientation;
+			if (qmp->mode_change_pending)
+				mode = qmp->pending_mode;
 
 			if (qmp->init_count)
-				qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
+				qmp_combo_reconfigure_phy(qmp, mode);
 		}
 
 		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+		qmp->mode_change_pending = false;
 	}
 
 	mutex_unlock(&qmp->phy_mutex);
@@ -5206,12 +5216,21 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 	}
 
 	if (new_mode == qmp->qmpphy_mode) {
+		/* Switched back before a deferred change got applied */
+		qmp->mode_change_pending = false;
 		dev_dbg(qmp->dev, "typec_mux_set: same qmpphy mode, bail out\n");
 		return 0;
 	}
 
+	/*
+	 * Don't pull the lanes from under a running DP link. Remember the new
+	 * mode and apply it once the DP PHY is powered off.
+	 */
 	if (qmp->qmpphy_mode != QMPPHY_MODE_USB3_ONLY && qmp->dp_powered_on) {
-		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, delaying switch\n");
+		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, deferring mode %d\n",
+			new_mode);
+		qmp->pending_mode = new_mode;
+		qmp->mode_change_pending = true;
 		return 0;
 	}
 
@@ -5223,6 +5242,7 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 		qmp->orientation = qmp->pending_orientation;
 		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 	}
+	qmp->mode_change_pending = false;
 
 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
 	if (!qmp->init_count)

-- 
2.54.0

