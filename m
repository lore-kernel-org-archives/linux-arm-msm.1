Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330325;
	b=g5iCdz2PU5kmQL2Q5vn+6yTPNX2GkvDrnRyLVTz3ts/cKifbQaC3M8eGr27OslfgDWxR
	 N0c7fVR56UunWyU5/rQMWcNezAZpLPniskNfIH5T2z0tzNN8WEDNhNy68kwWt/iNyI+Qy
	 SA74LgV8U4BJB4IOX2YRpkf9nCpebNqzeke99T8kf6vgH5fxivfj737utjiGm4bWb2yrG
	 zxm7d37LA2Yf+NBlGL5FlgsYdgyxsnrhaPRCJk6iuzdleYyK/8Ym3KPSgz/BL/CmrPrsy
	 8ZcF8/ydsWII2yFB+eYpYM6uEMRzA/1VYsrviEd8iCnG/rB2yRpP4e7P/UyHOle9eEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
	b=ph5/3EKKdo7lToAa5Qliw6EsJw7pwbZT5aWCSyfH4FfqcmaeEIhC671ahr9/uO0gthLy
	 HuoSv2JprT4E+xne30g6WspHCqSVcy9nrjJUPPiNXWZzdid/2jEIyrlb2IN5QcoS3+S+K
	 vPCXgoLhyz2DOv3KdqCZBaAWUq1pM5CxkRG/FLdVYw/XCHgA+qcM5qfhLsF8GUt7O9fBX
	 WRU0LUTusxsxppSDYcvuebdq39UpCyauVtnolPFI/vBTl87FKxZNyIQCWkv1NoRb8u5Lh
	 rhwCAC50gzMHu96881q4LLIDbb5YYMxUxd66hbf7E1Ojpe8zSDLPUoMmDyu6zJVRPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGYN0x7+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi0D+b8r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6613660A2619
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6613660A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGYN0x7+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi0D+b8r
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9F4fu726357
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=; b=NGYN0x7+UjM03H+I
	sehfT3J1cVRbSlgdCJc4pMvoG2LTsrUVtaepQca/Qeji/R6eiCWmuaTw0ZGmi8NP
	hyAQu9JKwyM57IJ5z2anik+MPSIV21x5zmHvY8YDKkB1+25CO+lOeSex6lftPWpt
	YyWmvYGjxr6Sd2SHVtMgTycqAYh07MbZF8EgukhW62UqIGUXdMLRMZYq0bFYa7iC
	X3waY+FU5HsObJd+rp8AenN+wQN6q8Dosnjx04WsIDUpV9r2MBIq5hxsYH2b/E9O
	r4vWQvXdWp1OesCB3yH2kJlXhVNms3f4xVBQi5iKIVLmkmKJ9I0B8LxknmcAIGaY
	3zlm/A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht6dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so8664401cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330323; x=1797935123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
        b=gi0D+b8rb5HK7GktrZvTNYb1i8deiCDim1kijQLTOgGuftakt5XnVuS1CW7QRPqMMw
         afIoe6x7f4hGKudRe/i1RTGSztHy+/Niol0hiCJC0aqjNRMloMVQuShvlExkqMRUdlAV
         eLkpsxqjLW42U5FOYif0pa3bSzv4JpFWz+g/h+Q5nONzqckWFmA0eMZUBTncyOvbICGi
         d7iq196r4EXYbq5xhmbT4vySHvCy6FQgmfdb20FMxzLW+w94p8Ezr3/qcP+e7wjMHPlN
         GNQ7ePRtOHURtRr6wWbiaVbKwc6/3u8t4YA0S89YPTI8qCG4mkybKuqI91hC+aDJU205
         Kn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330323; x=1797935123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
        b=bEgWqdIydwr8o2tKj7vWSbNDP5+mNyF/pfIlrnOE/dXFAD5w3RzNhN8V/lbDLi9XV1
         CGdZlqWnM3En//aj0qDEVL+ccefBzljB/2EMPaJXY8sCNHsJxqY1lMhWTOue5Fs5AoXm
         SXdbMm1Kuo7b4wAq5QxVdmDzSgT59Y/ROBiXA8kL4PspAIsuGNDEdM+knCL7E3Bd5ezj
         6H3UOt2TmhPQq4MxWNUAqBs/M5QhiL4ihtXABlZbVXTvxM7YiRiGrx7BOcCNI6Aw6GV4
         +m9OqLXduEdg3krYyejAuVimvv4F3ceLwBO1tzCaOVoqbb0EON6+9/t9zQ/9Bxsj4KDw
         8v7w==
X-Forwarded-Encrypted: i=1; AL+hErGYtLuYWGDUdJ8xjI9L2N9XfxGqx1NcwA7u9m1BHZ2d3dq6AHvowPE/O4jjQRUxJsryazFWelIfDJplW5TR@vger.kernel.org
X-Gm-Message-State: APuU4Z/KiRmEpTqUcy+t5L3wnwbH+udhg5ifPkqdPU8TI7GXMDsVACcr
	virobWI7fhKbpnccsXWkREHOzY34wqR+yaC86m6zglz/f/HlCPlSF7eqfVb7z0OZxqm+lFTzh/E
	bikHXAy0r9Mr8nHWM2kFlhLjvuYZarDTBBy0yxKkufsz2vC1E4XhM4ZSfwjtTCHwwUweT
X-Gm-Gg: AZFdTZfinDxQFsYqtNVd3p6dzvLYjpI3sqydq53shQCM6YMl1DQQIbjeWgr9hTG+J1H
	e4APsiYRU9bX/2yB/xoXM0BdIX60rK6a0hKd55Qmij7ZmlSc8bdbmUten0k2jeqzuxfgGcqMUQ+
	TUOGSqwVLhiE3kj2W2xitDDmfFJBvn0dCH8Y2/JNXVJwkNSYNuaM4lHfRVKQn/BBGoxgDC+6lu+
	TuPwcdFdpW+V/Z5ShyMfjW4iHPb6GoT0XPYGgRNDQeVFwGr96MJYvFv+SL3Bqr4vKhgoYiAg4DV
	37hrCuLpc1C0mlU44pHfph5DVnRfykYPt2tMix/M00wBHWiJDvT6s+Jl44i9fySEX/xbrLRMlRN
	YHd85YYC6nPK+lVa0MezDYeLHMwQBRoq2xDl54ZaORKf07yDL1wLBmEpcoNIb2xehitvuAFeHyE
	EhonUHSZO76cnjrdUCxGRtMn1Q16vcgnPEAfF4Zyz4XBaHPpDi9AkW0D/UphET9U2ekdVXvINhQ
	DXrgkmrgEwbAW7XhhpPH3fSszi2Yk5h9aE+40w=
X-Received: by 2002:ac8:5a05:0:b0:55d:8136:2260 with SMTP id d75a77b69052e-5602fe280e9mr29918121cf.74.1797330323320;
        Tue, 15 Dec 2026 02:25:23 -0800 (PST)
X-Received: by 2002:ac8:5a05:0:b0:55d:8136:2260 with SMTP id d75a77b69052e-5602fe280e9mr29917751cf.74.1797330322527;
        Tue, 15 Dec 2026 02:25:22 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:04 +0100
Subject: [PATCH v5 13/15] media: qcom: camss: vfe-340: Report the address
 of the current frame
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
Message-Id: <20261215-camss-hw-ts-v5-13-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX+RNFhuqaffPt
 DfbLrsOljp3RpuMGI1pToiZT5UuWEE32qR0bhXhvjVWiZhQRqDL6AJCuO6XjgvOlmbwGvwdGUSO
 XJ4TxMOXyEwAuWu9tOU4TV5pFcULI90fdiBYPMGzGd778lrkKjzWTzET9Wma+VtwjH/KF32LyVW
 hhkgmZkEmdngmwIKemuNaZsnQJu4rkUVdafucqQd2ImDRlEZXE1+dHaAdVfp8O3kWzANQ5nti3D
 si3Ad4vl0qZxXB1h6D62DXGh3dAwhCssW6Db82q0eV1Y2z2iBq/EURpA4PARKVbx1i+CbuGhsAM
 BQB8HXtDdAS+UzggUS9hZX3Rm8DMh8VKLW9wA+gayMDXIFH6PfOwJ1ZQu9u1hWBPdFOnZApRwew
 x23xgACnMf6pzA4LlfzPEWnSAllx9ijOMuaID4BU25GKFTevtMzlVEV3dnQoCBZEGMKPVTt5LTy
 om9im/rv56TfIYjsdAQ==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211594 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=gyVf6RCMiO2D4750RKcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: blzy4NR6VmLPq-hPT4lWhT-XQWfxs9Mj
X-Proofpoint-GUID: blzy4NR6VmLPq-hPT4lWhT-XQWfxs9Mj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX9mvlSl1JGEIC
 TtOjlZLK46CbxwdZfsVEQxtNrfmxhkqIavuKeTeIwci6h0ZSeFUV32EtygLXXVdCV1ClWWGjCJk
 jeO13d+8rhPa5VuXDPylJJcNM4OYzZU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

TFE write clients report the start address of the frame they are writing
in their address status block. Implement the operation reading it.

Documentation for this TFE revision is not available, the offset of the
block is taken from the IFE one, every other register of the write
client being at the same place.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-340.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-340.c b/drivers/media/platform/qcom/camss/camss-vfe-340.c
index 2526d568686db06a233f0aabe4bc176e4c440ea5..00bdcef55cf2afa43c4dc829c918ce43fea8b9ec 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-340.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-340.c
@@ -72,6 +72,8 @@
 #define TFE_BUS_IRQ_SUBSAMPLE_CFG_1(c)			BUS_REG(0x234 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_0(c)			BUS_REG(0x238 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_1(c)			BUS_REG(0x23c + (c) * 0x100)
+#define TFE_BUS_ADDR_STATUS(c, k)			BUS_REG(0x270 + (k) * 4 + (c) * 0x100)
+#define		TFE_BUS_ADDR_STATUS_CURR_FRAME	3
 
 #define PP_CROP_REG(a)					(0x2800 + (a))
 #define TFE_PP_CROP_CFG					PP_CROP_REG(0x60)
@@ -257,6 +259,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 	writel_relaxed(addr, vfe->base + TFE_BUS_IMAGE_ADDR(client));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u8 client = tfe_wm_client_map[wm];
+
+	return readl_relaxed(vfe->base +
+			     TFE_BUS_ADDR_STATUS(client, TFE_BUS_ADDR_STATUS_CURR_FRAME));
+}
+
 static u32 vfe_packer_format(struct vfe_device *vfe, u32 pixelformat)
 {
 	const struct camss_formats *fmt = vfe->res->formats_rdi;
@@ -378,6 +389,7 @@ const struct vfe_hw_ops vfe_ops_340 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

