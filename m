Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728085;
	b=rlrNjfelHR+HyAOqaqfwWekmCodttJIX7187Oih7b7TtYfuTlQoPTl7iUp2WlJMEomP1
	 VVcdre3pnM/7aK38P2LA73DD3N2qcqEg7wZz6YPaFb0xYec8XZODmR7wA+YKZo1n/tAxs
	 YprJrhg08nqm1dnSQFKkQsQ3MQ2Y+vJtfrysUoJWPaVzGjncG3ZA1QFEHsqmhG2+xZ4k0
	 zKJG6DZhNvF50bztVpAYIOmipC4TY+cU5iyGWysYdwyJU8ua+IP2tc8Hl83w+E7aPeT0c
	 h3punZjlElDV/mG5zL8yQerSLMaWxoxu876k0CN0uSMYZ5cFjRjyUN0aLu6iEOzDluA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
	b=u24nERrajjSTWQ5TbwmYOf8CUSynQyPSEwcLHJc+E2BvJo+4j47C2aSZBlW9QcrPjm5A
	 wjEN6cjhinZUt0+GQfTqQGHnYrr7jYWFTeieS1T4u9zzfAHlrZ8IZsNMAexfL4Dq9oAxn
	 M5P89DPPnV7/83G5BjCDCXJmUfjUrCAsZF2rwPjVq5gZzjHkshNXU6sEOL7CqqDIiNdo7
	 ysd5rD6sWaE71O7UPfpKGCYijV8ZXmckj2D9WupS2NZD9UmRfmAiwKqvAZjfmTFyanbwv
	 a+Pz2EfrBQ3TeXm0L9WhyAW/i8ezYfoaWUPYNB/Ny3+O11m8dFUFa0ev1YTG03EPtQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbvtJkgj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ8R9c7G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17B0606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17B0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbvtJkgj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ8R9c7G
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887MfX2872518
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=; b=LbvtJkgjrFnw2YKr
	4XXSjssF+84Y0ZcuksKlisKTwd5Z0SxUL9ulZMklrqKwXTQaQludaoXYa2Xhog7b
	7iRW/+livXTl7kIpuvX08bI4W/q6izSY1O8YhBRlG+TqBFQddcaaK7w2rspfD/P/
	Y6UXDmga6xmfspnFrA/NG7L1IJ72fmwxLgIDe1cgoBb7J4OgFq4rSRQyFdVASg5P
	brPW7THpicnmb7uDOTHo1WAnruE/XWK5uRjgawbyUJeFyzS9hHBLHeV4f3O32pkw
	hUsqOovPNzAHt45fOwTFpBhLKi/0OKtzBIMGx93Q0Bh8ASawbveWAMEZ5EVVNjMZ
	tqp3pA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8mjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:08:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-947a607ec40so435012485a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728083; x=1797332883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
        b=UJ8R9c7G347TtwZKAwCz6be19snISKX7PAGSkRKv96ktYCYZLXzu/YUQ/FMlWA3xLJ
         hrlaa6o9Xke/m6cSqD1iGAyUVl15yqxlgANJv4FoqPvx8vJ4D5Ox52OJdSBKLXEJU2fM
         vZnjmtLHcAoMtJFNTgbnQD78AyAZ6e5f1UuXW6YcXCy7bBjIApsWCEaWhDG9HcJoicXG
         CcBoHBv5zNnrQDd2GNU4FXgyvdPCos28RIZ0mMzDeWShRdGjnk/E8nZrxXcOuccBG5e5
         D9kVADuJOs2cf+x5TtsJmRQ6e6ukAUZZ5x6/AL53Yk4+/6qZzhwjvZiqGprPGhkShVcp
         a6gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728083; x=1797332883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
        b=eWSMEku1bQ2VxfGxXrpUhaDvUM5snC3vhEt3pboDQRIWXOJWJGTEI/enmiIbbYm5ha
         ZcRoaR8kTmvflr5owbOUY/HbzB6Wxzwr4wBd2snGmymKnwRqfvkzTTTlTtTUwBqUI3x8
         guJorl1i+xITM7AREbWV/2uenIxQiEBNuNSvxS0YEpyRz811MM8zdcG0ippwYSnZZ7Jh
         DkwxlitT+Q2+K7Eusvtk+Un/gSWbndzB1gAJyVo1LkyrFSyQX2QNsKtn8U5u3kUn6SrK
         kd3lTUOFENzTCMJhqzqiy+yga1pkLKzcxJTqY1J0WLoV2A5SUFr3Hd7XtW5ZX7+s+9qA
         Mx0A==
X-Gm-Message-State: APuU4Z+hlZilGwrZkTpeWjcI4mHW2LmGNQX+u9OgnKz305NBFKT8rvJj
	e18uVUH5uZDP40HPR+TJ1mlDia0CMIDZCrqzblP9OOxpKOIp3Is0cBNE/HDXRgFPiO6R5+h9Dfq
	Q81OIw4Ynkdd3+dETciaJFOGQRv49XmYWk/+kRFtvhKdk27fulDQChou10Mx9bOo+B2/a
X-Gm-Gg: AZFdTZcw0Foz7ZA/sOk9BWrKxGwvvOkl14yst8mXVyQ7QTeaXu4+5GbEqnWbWZJ6PsF
	mac3zqSRQ050pxuy80gElZjY4f63I4Nc4F4vIAo0RVLrza9QPYPHCHL6EqTKA/91ZDvu7dlBsiI
	6YIfM/8vHjYEWI8qQVFtc3KtEwTQZY8REZDmEppMb6k0UkW7TeuCEtYBpMOvp3r/zzkci7TAetV
	7QrkOHK0tQLZ7++fEf7LTTNYAlaB5BqPAzDKhG2r4EywwRS+JAlDKS//JAUtWd3hawK1nseGkKg
	8gIY+QZB2vLS88i12kbYPNnB29XyxjmRRUIGnmCnC7gwQZchWF575H1ySFTiTlpRKZ/xCrlxNLQ
	z7cn3NtQal0kyfAWyhssGya7eZUyNwinGPeMn0F1FBgY9TJ1V/KCzT/hGV++mEe5oUYXeHYELZd
	4sw3zX7QgZWKariYcWHKhvC5UU5ntgpI2roy7P
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr1907364285a.81.1796728083374;
        Tue, 08 Dec 2026 03:08:03 -0800 (PST)
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr1907360685a.81.1796728082861;
        Tue, 08 Dec 2026 03:08:02 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:02 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:51 +0800
Subject: [PATCH v10 27/31] drm/msm/dp: ignore IRQ HPD latched together with
 an unplug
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
Message-Id: <20261208-msm-dp-mst-v10-27-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1164;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=V6/ORxM6kpu7+T/vCVMZjZw/mcm/aebZZOdlXyJtbTA=;
 b=m+gKniGtpUTFNRMNd3vyOojvLlP6r16vUtJiG3Afvpr85nE233qYLj+WeHJyJclwq6uLUpbVv
 S4HL80UmUKiDcbKy0QU97+hGiuZr1NhXif6Wf817m9jScZgPrIXf1AN
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: kMo_5xdzcMKRnBDgjeB36ZBLVTp0tiRT
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e514 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=GWmhsmQFvB3G8ctGRoAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1lB1UmL2tYrK
 oUUknn2r2LOCTVCsF59s8lQ6N8qGSgjmbQp0G5YwOgLvvAXxqlUWvCLQ+nDS8CZfTK48SImAKI8
 t6f+l57B4guFm1RMUpozIHK27OIuVEs=
X-Proofpoint-GUID: kMo_5xdzcMKRnBDgjeB36ZBLVTp0tiRT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX018ksLZhOjQu
 r/kbGA9y2L3zixdFDs32yOKrJQyswQL4+xZlrkDYhBVou9GpdyZ8lJZdNnhEDZYPPYN53NkDiCz
 +OGX9Fk2krpTX/yKDaj+nH8Jd30DRunF/2yIC+Yl4ozKXMNf7yOkY6MLwas42WFNxtD36pJixuN
 MIoSaHgBNhbug9Z9FnbYS45l8yfjmKi92aYTl9m3X2BdjlO665jLFLOVU60Phntce25VU/SbIVu
 /7z/DhdSF7AofBzc4OxXIq5wdj5tpCrVHFoIWq1AFMPTAdTa+PYS+dq86bW9/NMOwFEpcT8CTub
 7kLwjbG1Zg1IFe+FyPdZ8rkw0/9yRLl7NTUyvrdW5U50T0/ST60MetInz90WfiJTO6mkqJjh+P3
 5cquG8qu5B1PBpL2tyhtYpH/D7Ii+7uIBBQ+9Ni+KlQmiXJghH77I/s+xFT15Z3VzrdhQ9bN5qm
 9I7zy5HPMiveGn+wgGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

IRQ HPD can be reported with a plug or unplug event.

For unplug + IRQ HPD, ignore the IRQ because the link is being torn
down and the IRQ may be stale.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ab6f4ed239c8..30a4ddceba4a 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1135,7 +1135,10 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
+	/* Do not access a link torn down by an unplug latched after an IRQ. */
+	if ((hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK) &&
+	    (!(hpd_isr_status & DP_DP_HPD_UNPLUG_INT_MASK) ||
+	     (hpd_isr_status & DP_DP_HPD_PLUG_INT_MASK)))
 		drm_bridge_hpd_notify_extra(dp->msm_dp_display.bridge,
 					    connector_status_connected,
 					    DRM_CONNECTOR_DP_IRQ_HPD);

-- 
2.43.0

