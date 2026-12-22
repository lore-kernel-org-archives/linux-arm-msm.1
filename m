Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922494;
	b=11CVteOKQ9mliCL6+FYv4gp91U5SSQd0W+32Qb4lHt/mSANtZArs9BnLc8Xg8vrmi38H
	 TGWjw9ZgfBIqpazykeFgdbjZKOJ51uPhOvu5G6O1jaKXuKRyHWdNP+b7o0q6NF821771U
	 Iv/iQLwNyzj4DV9mNsEJabU0TBp/iO6vuche65h9jpNgOPmaYgaQhFaHkl9VyJqmz0EUt
	 DSV0BHTl7UWHfho90sLp3iSKXlbADKlkY+KuuGL3ehT6JTNNTpLK9UXyoPjxIWKN5cqHO
	 KPqEMul+lUT32LjSdI4OdKT9JfdVsvIUl93Eghx9bE1CIohnCi1LXIKf2jsoaqTosJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
	b=HxTyK9snAWE3nGWtDU/8QQh5qFmfAdNzrZFXsL5NHHQH+rihbE3McnaFjCI6LSlSWr/I
	 6hN5qufJbo/9Win44py/J5qDc02aqEBAb6HsKkADFCV61zuns1CHMwzB/UTtbEVpAk/gX
	 mKB7JxeQYzzC3bZaeW4954PdGGzBw2A/V5M3OV8E1NdTjHbmGKGpBAKaJqONnG/vNqlBj
	 zFPHj4wJ4pgEHlrbGbCek/O6zQSeD024sUHEMIEGoWUwqOxwF9gWFXdffx+hZ9HI7LSM2
	 uQNQSdGJg+SpEJ+S6gdLP0ALD5xSCcQpaQJyd6KHR/Gq5NHww9znhDdGE5S49NzOlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3250E606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3250E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VT3B2289407
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=; b=FovgBtzOc83WH4AR
	1LAQ8dju5ZqkSk08m2KJysf2UAs9lXeq5yEMgGt/IghmiILsSLfGJrYBpENfCRGY
	xAnXPm8Ay5AhGJnzrKc+Y13A+WONZ5JyNTWLrVfxlWKLBL9dH7roFDJQfhgM9Hof
	hIlbAcOWCAW+HPyjKJftSn2KNEwCyuVeWJhWArVSx7O5zLYvK3ESkwsRgJTs5D9+
	PKqslxAq+J0VhbyGQv5cRn0zBI78EWkqfmtoiYuB4KiXKGw/Jg19KIp6ePMiDZgt
	XxWaqtFQKOzhAva3EbgkJx2aGAjKLfK5VqUEyKAFKxGUV2oQVHKeUbik7+uxOgRX
	d7tcug==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6hs3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so8967975ad.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 22:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922492; x=1798527292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=iV9ghZ1GWGKE4UXwbzjMX2md9fC9xRearOVqMWwEfVzikwNlgFTnJiuJXOWw1VH8E3
         /02YMMK6PclL+7F3Nvh6XYMVRKxEHyAUt6Jv307EkNHquq3wao5lcOo0soBl/4ZIqCBr
         URZIo+whurJ/rDQ40OJWfO7hZiua+InRfNRtsoRanJIJTOdqac+0N0/uFrgZyGV3khp2
         HXcFvWmj91N1M1Tryxz5KhzaKY5mEozb95npjFvkaq7ECQyBFJ4GKDdd3B4EUeMNg3RH
         1pu5EZTfLMzzi8yPEOB8AiLtiCtf1axK4vM2p9TpVbg4qgO1Oy1lit1JS3VKFeYlK8S/
         Z7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922492; x=1798527292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=HxmfDHlZCPh7n5V756h5PfUv7J21h1pehNw+LdwX/4UgQKb5HmionP3vGyQPxgtg4n
         ZDGSkGt4qc3MCLRdSMZgzvDQCEJM9nFfljpts3Go6sjcWEiwtXkGuhr1dlYmRIiMlRjR
         ZRlDEOenAbD8fTT6LRcZ60o0I6VWpaqP8JXboVkWIusMAvVpbdxTTuw8g4qL0z7kHOGe
         w2n55jjXDbOWlRsk9OysDlRrJlb0PcTDEqHfhMi3kQcKroN13NhWw7DZ+4a6xAxHdEhu
         squhOIcwvDoMz/cQSfJtdXlRxHTi3Dz6t0dRv3+wvvdSmwgUJJrQJzHAfM4h4vWcVS1+
         Ndlg==
X-Forwarded-Encrypted: i=1; AL+hErH8Bvc+meec3Yk1jEh6xUr+38K+v8gPGgd25vaB5ycAl9iA0PGIp41YyoqsqT+8zbnADmfjeaYNYW52j/2Y@vger.kernel.org
X-Gm-Message-State: AB4q+uHXQomzvhjKOrk40EoQm/bWTtVGKMPNbUCl5y6B77SWQaHSDlyL
	HfRZInDAIW947E27fFnRqj37sIJ6RRYSJNA94Wv//5vZHmhH4xMi1asN1IicBmhgP3w2eWr5Jp1
	S5H7u27FtflJ8JPxSohzwluEIrxiCKWsDVVGuEKzL1nIi6zSYJEJnB7qEWGOI+z0fPuv/
X-Gm-Gg: AZFdTZfMjbC+CMF/5CcsRpbMFksanY4hGrnrtB2iuKJnZy8KRBXXERbw/6otLabs4aE
	WO+8e8LyYzBr4ceFKFumaRPvD4I8ITdET1wNQZR8ntjPePYOGpk0C4j+rMJApLDk3l3eelAQh+B
	IB3TgIkioH8zb2RGbw3ohDPhp5SPhhdPLCHMCM4JfZuEe95XVkb9wUsck2W/6eGFGle0vHYLNxE
	GgDJz8bcOnxNJBLIZaZcboO0/3F/BNY9xDL7vOSw2jcNFozCS7o9v6lfhOhgVMS1sh6QWiK9dmq
	aUgu78vZYR/ttB/0QWZQ0pTHemWjtUkFN5sElfDS4jOLa2hJz8kmXAw//j7UhD5Zh9RkMI+0E0h
	bdFnzLmSWCmC6/Wrc31ntdsn8dfGa46h4GSdNsONSXz7heU9Od4rRxs1Zq49M9Aq2E+Rvim9Kzy
	IAM3kq8OeOzzE2G3s=
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261435ad.35.1797922492088;
        Mon, 21 Dec 2026 22:54:52 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261145ad.35.1797922491619;
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:21 +0530
Subject: [PATCH v2 3/5] media: iris: Fix NULL dereference in the decoder
 instance init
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-3-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1131;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=RrXfzmj9WO9fyYrv263+NufW8iCMqqMu0I9dwsrXIko=;
 b=CRADzy5N7zkbmyp97aMUb4tA9vhTKDXg609yObegH7THo0orAnHbCi2sDZF4POGDqNLaH8sFN
 +2NBpMLkmwUBJK+0ANOHzmfrlsvbgX4a7TQuk/KgFCVASLVPv/tuTM8
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b2a1ebd cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QVit9S_wQwOreKLCQWgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX7TfNMVhR+KoB
 lP9i5CODRpb8XI1GS7eg5ZgO6ADi0DHjAQQCJB+8tS5AlkfhJM3J0VFsALXga+KkQjGPJxTicxj
 O9Uy7R8Z9jPDA2G+4z/28bRh5Y3j0Ek=
X-Proofpoint-ORIG-GUID: xvTq2YaLFKRvR1nh-_lzUau9LIQE3-z-
X-Proofpoint-GUID: xvTq2YaLFKRvR1nh-_lzUau9LIQE3-z-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX37q+lmb/xk1z
 uzsJOnDldS6Vnh89HtEZhWteIbXMIPSZ95gqX+Ctkd4oNo7bNvrrH4Nzet5sxskvWJLdJMVX8SF
 9DJgQDLZox7V+EJxK6zQkcktv4/P08v9lUphSYoudSDoJhJ92JdfIywWy+Jjfh+onu0Dd/EMP4R
 MWoMSAzt0JArhttVhqU/e0VoQmn5Q6+5G8kVvWgy3j1WTxKjW+bc0oOT/aSYHomXYGpikaltdJ2
 1itnYI+WPU3TC5yT1JzSvNH3dpovo469fY8nHgd06j+A88Lhm2OH4myhoEnJEBrHg+DF3vPpAog
 hvzYzEtrvie583ATTZ+M2FP1cVNveeUyW2ck4B2BNdNL/tNAe/Zp79G2Xetcqnv5ZaSmayvfJhG
 WqUyoQgxWCfTLdbusL7/NIbWzaP6R/iOG4+mgY2d04SBJJaRWiAQ9vgNEx96J+ufEpeC3QjTWbM
 LI0M+aHyyvoO457kb9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

The decoder instance init uses the format structures right after
allocating them, without checking for NULL, so a failed allocation
crashes when a decoder node is opened.

Return -ENOMEM when an allocation fails. The formats are freed by the
error path in open.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb0..2c7d173ebd0b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
+		return -ENOMEM;
 
 	inst->fw_min_count = 0;
 

-- 
2.34.1

