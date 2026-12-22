Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946914;
	b=35KdQLifiFdhU6EFcv33cbaz8yxkZ5q+k5tJKKP95dqNmQbKJkzgnCKIn6F77x+UlrEJ
	 GzaJvD6awNw90+rW60kOqTx1EzjrYoED+eFMIz69RgnX6syOMI9S9sfeLKhb/8xsUoBNM
	 dB1gy0uUXOFfl38c/PyK56TKzTYfVpfqmqWq91OrjZXaF/djzj9xoXwLrvPdHXGP1mCyL
	 A624eReCjg6r5tijINJChvJo7g/oF6sz4L0nwDOc3UO1UwWVqvesTpvwxKzpGHhAcodFz
	 Uk2hiK/dCwAf5SoxlgVT50sVjeXoiy68FyADi8e2UEeoPOMbTm++aTaEe0pV0hhgFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=;
	b=Xxl7FL4Lc7OiYnjW6WbUNZRRgPWZt05VT+1vqNMeFpa6Xj37W/IT7/+u6kvwkMRAHZ85
	 zDElhd0gsLWjVFns5XuLHBd3pM+ix8Jw542STcAiU+gopVIVmoFnlhTDaakJ98rpDnarj
	 qTOHDC3cKy6mz+TcHv+I+5yq32sbGQtXTHplZlukpUDpvC9VwZgYTUvQqlpCv1UGbxeBp
	 6Eeok3s5qnryUPwYckdYBjEVnLCr/oQ/Y96cp3PTm+PiXkWBkvLvbLqq5ftz1JWYpR/+f
	 0wsNv7MXYMg9DFK3CA4JuXToisqcmWJbWcvavlMzUvomTESr53YaljuL+FpghFNH6Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k90I728p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnB6dCr1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC07A606A33E
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC07A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k90I728p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnB6dCr1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXS2A3910663
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=; b=k90I728p61VQCQ7N
	iMGqRkMk9+RCmJqoAYzslq1gF43G2r36rRyPH7pCGMHob9X2HTtLQBGZq/0WLxds
	rg6zMvX3781aSqTci6BgMFZ//kb+6P0Fvtu+d5wsRC+2Qwzu9tlU+xvUqBymHzwn
	Yt7BWjhjOU5uaDn0QtfaVROCc2OlBgV8c196xQla/FvsxT58qe70TXdiZOdh0Nks
	CemVJ5KZvZlCd55RVxrzEvOYS6bELGV9YYEkKE0RAGJeb3PKJg+GXCL8gTJaOpXj
	3k1RK50yIbQoqGAn4sWwOQlIDIqAFUR+LnmBJeKtqDmdRcfFvn2Lj0rMZhR2KXEK
	gDrYMQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww0pmj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:41:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95302c86b9aso129804985a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 05:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797946912; x=1798551712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=;
        b=GnB6dCr1JJ09a+7hmwLFLWTYo2cPdO3VvRrDpBW0f24p7rsIh1JjL9F34Fq0BFwW5U
         tf/0xeNbzy0BsEnyLRt+Aw3CxoCWK5ttPN/tXSx7NRVcNEbs1s/PRImUNG77dtYzx7Lg
         j2HRKyuYUrg29a6bIv+cIs80UMdzX9CTnuP20TIJAZNvrM/EQ9zk6/98kQ1MqyhP7GYp
         dhW62zkK8WoObMzi4aX13ERYCzTowTPBZLN/BfTBdVEq/8SvFqiQDKE6vtlN4mPdrh8I
         uT/OxhO7069pqa/UmAZQUT8M3w9EVkRp8SqgIz2LAX+3gpGsbRhlwTJxW74e9bqVY011
         r0xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946912; x=1798551712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6wSEapX8zujY/MR4E49lRlWDCTkzZ9OsSa8lOIaAJ8=;
        b=E49/83z7YsAGLhL+adck26C37ZvnxPRYMmzc4Skkw4R5LwJmYYLegr7CFx+zq5fwtF
         UJ2XSkHpbxvUdv0QhRoAv/hq97FIjhS1pJulpleKOcIcVFLeeooAfBv7doVZKSjqD7Zn
         mcHdpwqqUAjLZqGbpCEp3BzXKbcsyx5DzQ53QMLEcWPqOPb9JoB8ZZE85+aTkPIvIp3Z
         pE/USOO5bE5dqgeGtzp62pMdBK78mMntOjjM+IciQhiXwj1ldvhX0NMHW9Q3xKdqb6mE
         2ttrvx1LN8TD59s8Ietvcq25NB5c0cX7i9Bz3Ob3bqdcB5HPksbnSECPeAclwa/5j8fR
         b09g==
X-Forwarded-Encrypted: i=1; AL+hErFa5iKOpmqEH6vlNeexYmAWDEdJ4x2zMqqAuPkL+4mHMLtsj3D49N5HwE+egYTD2Ht0S13Zt0ILxdm4CYHf@vger.kernel.org
X-Gm-Message-State: AB4q+uFHR2klWtPWeGM3WG58x4uGu0vnN2wLd0YMv3sGlY9vDRJsvXHp
	HtwB3kmPTZEBulvXDnk8ULZ+8IjhghkKxiX7MggBeRiflOiJ5TpleXgr8pGJ+2y6KLQaGRi6Lfn
	m4sQgMZQWvde1XlYJ0Ren15ZKQ26g76hQYkZ9DcTtt+4lFpX+qHu8qSzn1xybbcOAx+b/
X-Gm-Gg: AZFdTZf350w4Gutg8jdCgPVXRx0m9y/wZ8pQwFhmmSNJcrrh0HSTxGGhYz9sfSOE4Us
	cNrmjLtehAGZUSYdonX8JhJSOIot9RXcDVpHMzSUi8eEeB+/XVPqG17FD3cww9aL9LGneEdflIW
	be83pXFFpYwR7nSa89KWR999EZLy7CtbWc0pr9BjVYC95RU1E8uTKi8vw9RmKyu3dOqyFkg2RAz
	DNbDNHvg35zf8tpLbneOAo1+UFUYBUUJVhWhe4OBJIftxP2BWcxFZRiCOwUI/nKSA+hhtxuNEUs
	ePgvdOZWWA9xpAXzL0M0pUVbXXmQ2iYVMqwgcJBypnEwhxKBGcSS+Z32xv57kWBkK7DM2dYrDDX
	W0nG4BVDOxi9vPJOmljKHxopErceEDJ4d9aA5iSPl2fNbg9xclX5iAPFXp0rQEzBJyooZNOqGmj
	Z2hF9eWnCFbyWUGil3Y/VbK8ttN8ulfs/37wXC7m7tO++R4GdX6TGRKQUY4afkkAEi1t0aYZQVo
	9UG3/inzbXHkQ==
X-Received: by 2002:a05:620a:410c:b0:953:2649:e4ac with SMTP id af79cd13be357-9562b366719mr334162685a.13.1797946911982;
        Tue, 22 Dec 2026 05:41:51 -0800 (PST)
X-Received: by 2002:a05:620a:410c:b0:953:2649:e4ac with SMTP id af79cd13be357-9562b366719mr334158385a.13.1797946911479;
        Tue, 22 Dec 2026 05:41:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4944283f8f.15.2026.12.22.05.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:41:50 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:41:43 +0100
Subject: [PATCH v2 1/2] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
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
Message-Id: <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
References: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
In-Reply-To: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a7e20 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=6HO4WSjz_GUoIttMVRIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: W5ynrJpOW1QFxmfaDWCxWza95GBnqa_3
X-Proofpoint-ORIG-GUID: W5ynrJpOW1QFxmfaDWCxWza95GBnqa_3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX3m1GSGCRrHlY
 4PYprj0kIuZOxqmPJlVvKOcpbOf8a8PTAYgCNvX+NuSsaZV094pM6NoEvKJx/NwGxFbTfTNjH6b
 KPZtDZTldEAZGszdbsvcEPv0y6ELz2w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNyBTYWx0ZWRfX2f6uEhObk2eq
 OScIXH5rdIYAI3Fn+YxYpnQEWmcqkGsjoNViiwBr4r5vTTXv95I8JrHbljT7lGp7BXk3YmYaGOt
 2Ux6mr3tbhs4OVqzL/CTPE+d4R34yjxCMLnHDrQFUbZZrJmeaaFY2gioDnZBy9mERWCnSt/smWD
 WB6/vgLqqhRy+oIoP3D6psquHvseWNN7LR0G5AR9ODMUglKIYnAkz1V7X3PlXHFiQ96VyL6daUG
 gL5fbs2+NW/f63FqXNFyY5FjspRSOdIYtyASV9cl4aNpIFtKGxmQ4qEOdztDqkwM5UMVCMvQfD+
 U9iYD813FuNkW8BaOE7VTfIezTfh5s34+xKztU8b9e60N8CTiRZET6rt0P3xdTsVSQmJ+fT/ZIl
 0A4CRxMqgvwXD/LOKtwVlR3PDYDmuM5R05ySB3or7rzywu/fYx9exzzlzWxlkpmYSDLzmdQnRzc
 yeTKiU/MdzXSfyW+1gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220037

__video_try_fmt() unconditionally clamps the requested frame height to
CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
lines.

A line-based node can therefore accept a height of up to 8191 lines
with buffers only sized for 4096 lines. As pix_mp->height is later used
to program the VFE write master, the hardware can DMA past the end of
the buffer and corrupt memory.

Compute the maximum height once, based on the node type, and use it for
both the height and the sizeimage clamping.

Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8dae..02f339ace4a3 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh, struct v4l2_format *f)
 static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 {
 	unsigned int alignment = video->bpl_alignment;
+	u32 max_height = video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX :
+					     CAMSS_FRAME_MAX_HEIGHT_RDI;
 	struct v4l2_pix_format_mplane *pix_mp;
 	const struct camss_format_info *fi;
 	struct v4l2_plane_pix_format *p;
@@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			sizeimage[i] = clamp_t(u32, p->sizeimage,
 					       bytesperline[i],
-					       bytesperline[i] * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       bytesperline[i] * max_height);
 		}
 
 	for (j = 0; j < video->nformats; j++)
@@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 
 	pix_mp->pixelformat = fi->pixelformat;
 	pix_mp->width = clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
-	pix_mp->height = clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT_RDI);
+	pix_mp->height = clamp_t(u32, height, 1, max_height);
 	pix_mp->num_planes = fi->planes;
 	for (i = 0; i < pix_mp->num_planes; i++) {
 		bpl = pix_mp->width / fi->hsub[i].numerator *
@@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			p->sizeimage = clamp_t(u32, p->sizeimage,
 					       p->bytesperline,
-					       p->bytesperline * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       p->bytesperline * max_height);
 			lines = p->sizeimage / p->bytesperline;
 
 			if (p->bytesperline < bytesperline[i])

-- 
2.53.0

