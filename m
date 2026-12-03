Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342162;
	b=4Hav/AoC/MpQAOx2P3bdXqNCeHELkPFYtxKH5n54WsUT2h64XUWXIlyzDymFt7XTDeG9
	 ccShDgnZEyreu0Mj87bHidFE88bsMlG5t0L21iNnwmlGbEVVGCVXPW+aN8XRMJgk8NLjY
	 lHyFGoqBQ6hxUwIQSBcammRBKNcnVTa6xc21nQIs/P0lY/j8mQZZZun8elk7QZA7Wm/I3
	 mdnfKnVW/QCcKzBN9C8x2JrmBpoCUPl9pR5zyIuodrdA6JkI87P2gP7cdBWom+eV915BD
	 YhDzI5ay/3drGj/LhH0eeDJgE7koyKe79hnwL0f25eVTFbxJ3ZnJS3PC07AZbY5Ybtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
	b=sG7hrZ7OrNEQCDeDkJF5w46LBelmjtaHO7YWSmRVTbfgKwu1HH0p8lIgPpXB1q20CDS6
	 z2VlcF+RDMD68FuJxGDu3vTxKSqbIS0RM1anAzbxBJlEj90nr6hT0oBImilPMwEKmnlw2
	 Y3S0ahgcGtdyYqmu3u4bakwDQqAsr38LqPcicN4f0d26I+bxNolCHUN1s0CR0ZFguSOdV
	 lAlpSIQ5pEWVAql3WJv7gOKRddOPf4UV9MRL7aGHQ7jtqMkDrFXIcmtsjSIyE73JvddQK
	 Hn3t1vsPgqsYW12UanQSGuaUHOWXh4eGGVAdbC8/QdX8I/dWVmb6DtX6Glu+ylRpt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkIx+IpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XryACxba;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9173E60A2609
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 23:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9173E60A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkIx+IpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XryACxba
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6rN92564115
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 23:56:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=; b=RkIx+IpX7/zY2IWn
	vdXN+F4fEjAw9qmkxguYbDpbZuV0eQ8XVW/eSk5tMaVhl7eTTrY0EftInqo+xHY2
	g4Pi5kes7AXRndhrHASTgZjahgau+PxQuUnkKbJ1MZeUXEJuIl8awo1ZrEKTJAs2
	wYtQmhELWxu7F+FIPYecR7IsgURBRmRtTyBhJoKP/Wbnr0M7vj1weCr9UpwKeQf4
	uH7BurdlFytdpbPgouHtgfifj10deYs2icGVGYBLqp8xAyorhuSOrJ3G/0pirTNv
	JwmRUx0Ox4sdh9wXjX7SpHuwV/BIaq1D92fjyIXUGK1+yM/+ioxqc7sxh4pm0IBq
	ld+W4Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg250ny0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:56:00 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3847a8f4e77so66767eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 15:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342160; x=1796946960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=XryACxbafcFf2KoxY8yPb3Cq8E7sucKHG+oepVVBi8lhy0X2py1hOK8+gsL9JyDeLB
         zzg3wbVOztr5FyQC/md47GH/W2ltFuX64B2flcqcV0F/WKY4votZqBD+fznlCzS75Fq2
         hgYDdX8U5NndEBHcnRGRF/z441yaUqNSpQulEyzYWJy/Wx0UEHcauQjZxSk7d7Ige11n
         3MrFoBOpGLynhQK2vvhsg8+2aXjbSijiLoJXeSHlAYuG4s5rG2SktRD7ozVkWoZHOp00
         Z3CdWGWzj+06spmdZ+UZ8uazwWbgEiLPvRuQuzvc5O05UmYpuGYCk/A7EFUfuoCIKNRU
         H7eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342160; x=1796946960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ug55ptDrOQC0PotL28ZPonrD6VDY36rLarz5e7C18wA=;
        b=GduRdHHYL48gmbFd4Hg2TYp13+BCcJ7zsHt6Jr7EGWCb6Nl9gJy7AlWwJshX+PSL3f
         8XFqOPZNp74ME8NpEAIab1FQSLII/FBbYT5AW/dWXWDVUf2JbQO39S4XrUn6rPhy/sXE
         HFTNJ/WZIqxXnfzGdWANuUJexGZUgyCadtFsCrj6QzAXPTWYpYRtFSD/Q3J2koXqTRcX
         0NY1lDmaFXvUDnfZ6ngVKxGJ9CSRhUWKW4C6LYC/hzoty6ZnTzQQsQNlfRA1c/AWGdcg
         eybzUGWATiuOFbPk6zlslGrCc9lduv+VYhBowhxY/M1BTY8lSJ6GR/lWIjA3+/XUSRmn
         XmqQ==
X-Forwarded-Encrypted: i=1; AL+hErFdLVX7iT068wcha6ZNVB7A+pDAp5vqoE8Pnl42yV9Wdi8HpjG5UMw3PqGSSkgvKymXvrnC+7BXAPoGwkkA@vger.kernel.org
X-Gm-Message-State: APuU4Z8ld92iNO6QaudBoRR7q9nu7YiR4DdoVnQl1GvtIzMXnF1Fd6vS
	ocGQp9ISsoMHtekhFVnTSq5ybrPln/GCAlPgE/AIZIlomBirSsTcmfIu91H9wT7Ej8ndWRDlw92
	3caeSctBVl2DTFDzScB2yKE3XJ/INQ1FiJEr6tAPQi2WpXojF3tiyb4xsWWGcG9+Ap/0+
X-Gm-Gg: AZFdTZetBtrlo7/ilL1dtqf6oaQUPiQFS1/O0InSKbZYtH2MEokrFMZax+b2Z4yFvKj
	px2p+fobGGGeWmPPelEr/5O+CEjQFgIiFQ3iCt1zit78yz5HdHSpGRJDNAqOKlphNR128XCEjpN
	TdGab0cZsa9qfROv+4p/YGSYGTUtYeUoimeN9AaXj+EM/0pFAxx+TDwFN8uht/4BGzsOX/jlDGh
	tZUQIJaCxl/pRteXWzqamNQK/e/EmVHX1hqqN2/UgRWL40RU/v9OkW8kLcRQTwpKQsIAJVPeXdM
	+578UaJRExuJAIx2zUmLcr4ED8jIpz7QifC/FZgzACPlFO5NiPnRSq+prZo2cipnfJPIN4s6jqg
	l1ueRtLQ47bxXEVQvL7PGPXKeW4NSYczhve5DwmbgprxvRAURImDIxJW77XTRfAk4kvy4GqjUVe
	N6fyFJCH2VaO3LldyA/H75gAOvHnBD4V6o
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr534766eec.2.1796342159315;
        Thu, 03 Dec 2026 15:55:59 -0800 (PST)
X-Received: by 2002:a05:693c:65c4:b0:381:6297:8f99 with SMTP id 5a478bee46e88-3875209c343mr534728eec.2.1796342158756;
        Thu, 03 Dec 2026 15:55:58 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:58 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:49 -0800
Subject: [PATCH v13 6/6] media: vivid: add VIVID_CID_S8_4D_ARRAY control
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
Message-Id: <20261203-enc_roi_enable-v13-6-d10229418161@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=1950;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=phTucLpL9q/Ln4EuspmbLUgrEFTjSDEVwhc3zvWhwqo=;
 b=pPTqaOCpxKtjtWhDNRh3OYG3cMM63BMDIpgYFMNyar1Z5Bd/NaOa020W18WZRxqhr3/yafAvL
 YnIkUczBv5/Awa+0/tJuhtGqoKJBOC0G+WdwSCbrLwlULQFLYjA9rwq
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfXz26ycPBa/2Je
 SWL5cc2re0ulir5sFBvTgydfonSRQzifpNUvvmE7cNvoEkyPCPcKrAnSkO+zmSI2C57J36KBstP
 5jSm0IJW3VX/OFw9xbHsJPBkvraK4bE=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b120190 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=sfkT7zIqho72fKKtG6sA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: qLMi79GR667R40CNW0o74kwOFOlgkZIx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX4CwFNd+nMIuD
 bd1fzVGSb1DY9J8kjL3S6V6Skmpe158/iY8j6ksit+x9c3lE2Zp1vi3Xm8DZjpxCRu2B15sAzUn
 sfVU2ZI17eLCtkPuC/NxWXSWqguBqIcE7J8WccjNK9aZXyzNJZkHuW/Aoxaef8nOYyrsFadgQUF
 ELX8bHIi50vrm6d2r4nrg1IMQly3+MHFp+cjpHQnRgd6C1WspCs1It+A8QwBtxlUX3crrZbMhyh
 rwApiiL3pJx6KBT2xCmtAQWatdNgECtKBuZ2FTNfAZqZBVsvyWLa8gKJJ6b3uaxNx9nYWBZJE8A
 DYQjthd3kpaZ74toK1NVHeNrue/rvkki8q0yjJlzbFKbWtRc2GvrxS1V/LSyy4MaJ93CZPy4Emy
 0ysPCPFAMsSMYH4/8lzOHKvSjQ5yzopY5nVKn8vpZ/pRREY8xBBl8K1WjCcFZ53ZKyEJM7I/IiB
 /UInkWvSuhNbr40Y5kw==
X-Proofpoint-GUID: qLMi79GR667R40CNW0o74kwOFOlgkZIx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

Add VIVID_CID_S8_4D_ARRAY to the vivid driver to test
four-dimensional arrays of type V4L2_CTRL_TYPE_S8.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/test-drivers/vivid/vivid-ctrls.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-ctrls.c b/drivers/media/test-drivers/vivid/vivid-ctrls.c
index a8a134b36720eb56683fa6b3175032a090db1a2d..60ceb4e1804c24cff93afac9a59ec180e539093e 100644
--- a/drivers/media/test-drivers/vivid/vivid-ctrls.c
+++ b/drivers/media/test-drivers/vivid/vivid-ctrls.c
@@ -38,6 +38,7 @@
 #define VIVID_CID_S32_ARRAY		(VIVID_CID_CUSTOM_BASE + 15)
 #define VIVID_CID_S64_ARRAY		(VIVID_CID_CUSTOM_BASE + 16)
 #define VIVID_CID_RECT			(VIVID_CID_CUSTOM_BASE + 17)
+#define VIVID_CID_S8_4D_ARRAY		(VIVID_CID_CUSTOM_BASE + 18)
 
 #define VIVID_CID_VIVID_BASE		(0x00f00000 | 0xf000)
 #define VIVID_CID_VIVID_CLASS		(0x00f00000 | 1)
@@ -272,6 +273,18 @@ static const struct v4l2_ctrl_config vivid_ctrl_s64_array = {
 	.dims = { 5 },
 };
 
+static const struct v4l2_ctrl_config vivid_ctrl_s8_4d_array = {
+	.ops = &vivid_user_gen_ctrl_ops,
+	.id = VIVID_CID_S8_4D_ARRAY,
+	.name = "S8 2x3x4x5 Array",
+	.type = V4L2_CTRL_TYPE_S8,
+	.def = 0,
+	.min = -128,
+	.max = 127,
+	.step = 1,
+	.dims = { 2, 3, 4, 5 },
+};
+
 static const char * const vivid_ctrl_menu_strings[] = {
 	"Menu Item 0 (Skipped)",
 	"Menu Item 1",
@@ -1740,6 +1753,7 @@ int vivid_create_controls(struct vivid_dev *dev, bool show_ccs_cap,
 	dev->pixel_array = v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_u8_pixel_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s32_array, NULL);
 	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s64_array, NULL);
+	v4l2_ctrl_new_custom(hdl_user_gen, &vivid_ctrl_s8_4d_array, NULL);
 
 	if (dev->has_vid_cap) {
 		/* Image Processing Controls */

-- 
2.34.1

