Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330307;
	b=VFVoIa3s2vglwfaBDoKHxnsofUUjGtrEyzOGpziz7fbdqDKtYH7/PF1vkXn/DXG8m0XN
	 F9n09+CNk6krfwsRJWpNJ5Q9N1a1cno/s7fSHX9Cng8Mg7JzDmgy4jfIshrcoc3/mTNlg
	 A7ToAkvWk+TzjpBiskJJK7X+b4KFPPmRqJfmDCXbW/4UF6HCoQoi2NoCp7/IRxqUJkAoC
	 zCG/oNkj3I4tVw2Jge58e8W0oyNIHRkSn1Y3Il8DxQjdwMBidHWnwX50OP+lO+3VZaMux
	 sXPcELhqdskWTlHWgQ8hVV5taSFqvtqwWZUs+cjKE49KtZSaUKPGHiARqpne3cCTqlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
	b=qSyXc8ZMcAl+o8Hjs0RE3n4+JG8nA3vWizEXySuImnSu5LrE1MGP/R1gykrLuBfLJaBG
	 6gkNKD+fb3olTRkW9kJE93spTR/ULnx28a1zAQ1foG/q4qllIt4wulKW08h0lS9qkwytF
	 Bw8eTcAfAnhp4nGElR7rx27lR5NWcbmihaIRQnphTmx+HxCJ8y2nBtHkQNSFX373XKiKf
	 B7+PoOmu1Rf9EcNIOAXVA4uh4rpEKyN0+iL/dXRv/vmcGIlsm+2sj/iyPdaAApFB5blTv
	 /b02H8zYidanzW/oYEqcdOGzzvkDwO+m/J/uuF4jMIpRO+SKUdcmNBQyyx1TXP3bapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVDXrd+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmsSe91o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A90E60A260B
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A90E60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KVDXrd+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmsSe91o
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAOBOx1465479
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=; b=KVDXrd+qWfKdNKR7
	wfuBpiiL8F9623e7hkRwYuJjwsp4f9XTdv4wacW/dt6ULCJIQrbCX7REPVHWaEm3
	CC4bd0sWCdePwR+08DNapS7eYxd3EMC6cDBhIjnedyZiH6ojBiluAgc/h9HsGpLQ
	7/hOnty4T1YYoi64lmO4W7Fkbqg2595o3lZX39QHOUqpPk5i/HMRuCIlG8C6P9lY
	5ahdY/KmMUb7KP9UushUIBLjAzEM4bp9I6EuXeSJPN/yAuWdJddiEkkHhZqif9Yp
	Tz+YVBTWvL/iZnIN3yTvhwM8GK0B0iGw6h/LsDbPrKdDzui7GPdxwB8d+9bP+qXi
	+rTCJw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41bau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea074cb4fso6632641cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330306; x=1797935106; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
        b=CmsSe91om7M63NAPQsqcDF5Y4+9oGA6zYCxnRFYvdN0ye7GDkt81jjAY4Vlv+pQCRN
         63E52ch0q60Oi1S1DtF3UvphSHrBMBDCJzsiXYmtgnWssiQuGzyztQOMfYP/RxdnVPHP
         o0I3vZoppY0KvB4nBwVSMu5VfDUm29XbgueoDk64Z4T33wO7kQ0u25pOCKSTWEUJt3oL
         o/IikljyRWsrLMrC55HdiHZA30yskrS0YgjTWixTAMLsWzCFynWUdR1dgrm6EKBxBJhg
         kkbvtSr/G8N23zD9VvlDDQ8VjHSyWmnSoVSH3hBPpvB111i1Q6nHlpKV8lVe2I6fXMUD
         TodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330306; x=1797935106;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBukWCUFNiodVNPd6sy/t3aJ8SYozlNkptMKyflteZE=;
        b=rRESz6C2ufhKJCHYf5OO/EyfnV43jzjxpN/9vhHBYpLrGig/89kYcTR6hYldD00DV1
         FstJ4AXcxRsQeG0AnPJYGOMDrEsuAFoe+5+5ZXvwrsSQDfwUcgcR6OtMCM9UoaaMlooj
         Lm9AfYG+5mFrnLM8zprHfXqiiP5eBKvbpPvy8b9V5MUAD1gD+ez74YfYrGWag4oXlq7H
         W0DxVoriYmoazosvd5NtYQTnXwvF4LJz4Senw60svhTcm8bkYOnOXiMiz9CCjucPrhlr
         37M6/LvsZ9b3ahJMaAn2275aMYwJa7z/a0uyHQEz8nohNbctgPryvNMUG5JGjG2/c4sV
         8hgg==
X-Forwarded-Encrypted: i=1; AL+hErEYUO59FpXAW4lGRLl4yNLl9U2N3BIyJT6kBG23t9RAG6DVuUMjN9ui3meEStCLMNTXF76Jtl2Ms7O+XGoe@vger.kernel.org
X-Gm-Message-State: APuU4Z+TVwCl4aArGQ1eNLrOtuos8BIMzRDuUe9QVg8C0Zu8hhacHzMO
	bw0cpzjtCFtFtfDBn/LRLPPo0+BRcZ2aijBfVM+7RbHnLbbXLn9DsdgU9lXGLxzHfTJ6I6xQHNe
	AS/MDD+vHmOR1f5SxECaqRP33gonUxP1T1r2rNzhnyp8LJjiUuJpqylU4Ovdeh4Jr+1A2
X-Gm-Gg: AZFdTZfBaXiX1rTI8vSrZ7/ymJQDHrU+7+s0dlmhgwtOO0IJyZ0GXa4sEgILQd6Yz/8
	8i7/M5EzEsHT++XgsNUytRqthtCb1TCUq9qK7xHPJSgGVfJI9rjgNMFJU7Mum6bcmR4a+iTtODB
	0Dbhu6xdaO5tjm/4Xc3v7OnULAzzQocqf9ciZikdgsbQWSCrWDLraTw0k8KIc8r+fOIRKeFN7+d
	aI6gT0xJFG1sGVzsj412pcsXGIIE/qs/Eu7zuwMUWlzPQXirVabKJpmZjzP+8WL6mpZNH/x6ZYn
	tMx7OwoQnK2IuaKlhqKFml4lizwuNAMSzyDpu/loBgSIPVi6zJzorfUheC2vFuUF2lNcTWtLlvK
	7t/b1dPyj6aJ0gs7pjyFCVQbQF/ifvUs9JtfMFtgaZTgkng9sHtowcs6L6WTgG1bYBqwEzP+h2S
	2IbEamvgVAy0QDmfbS2aKnkUNjFVAsQBB2Lw0CH/nQIIBSorFZA+jzUGTBOc+6pHjJB5QFXI1eT
	YiQCbAcE5BvUBZXnpv1hOLrVTsGsQdvxR3nnNQ=
X-Received: by 2002:a05:622a:1b88:b0:532:9282:ea51 with SMTP id d75a77b69052e-55eab58cbaamr147631661cf.38.1797330305616;
        Tue, 15 Dec 2026 02:25:05 -0800 (PST)
X-Received: by 2002:a05:622a:1b88:b0:532:9282:ea51 with SMTP id d75a77b69052e-55eab58cbaamr147631471cf.38.1797330305018;
        Tue, 15 Dec 2026 02:25:05 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:04 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:56 +0100
Subject: [PATCH v5 05/15] media: camss: csid-gen2: Report the hardware SOF
 timestamp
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
Message-Id: <20261215-camss-hw-ts-v5-5-122f2ea5108f@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211582 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 0GI8ctdDLafrFFYuAIkYTHAbcPsdtOA-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXwW906wIq6+oC
 h/l47yMGjQ+ITKdjwS4SV4WpgHBHFcr2i5UgwfzxCLo9OmrMbGxNCQrgvnRkGH/gg5egBnV7gBX
 1f8RxirRWvJx3rm35uBV5zL4Vxv12nwqW56dFecI9E4GP2VQcmzM0/Ppf3vYiVPmbkcDQo681cq
 XmnaibWPX2Z6eYi6biNyzjcRHsPM5WI/IEBhetyISo07e2i1SSxdLuy7URrnQ70Uk1TJBrhY+Ye
 f/WXPOd/JKFSLCZKmrJ+fP5CnPYag2jy2Bygyif4Zi6meP2gnd5G1zf+KXSVJV9lo/ilpYB/Ctl
 vy4bbYN8jVEt/XypwfQIo36iZ4f2HlRSxuu2zDOsJW9pPahdriF1grIV2bn/ruLyWTH+CdIJevp
 D2o1fIQ5NBYkpiQx67IYVwgN4MZYfXtdKLknmoIrau5zhX7iHNvwIRRamGJjUO2s4/CKUsC+vVR
 L2ym05g+WSE/ro1QmXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxZ9w/VYoC3hI
 kxZvHJGjf/0xT98Uj9LCvS0DQLPY+TvfOby9OkAPHjYpSHSe66gSt347CQ+QDjWYI1YAENShUJ8
 vUijzpgCEnHtV4nsp8hvB/7hnBjZiFw=
X-Proofpoint-GUID: 0GI8ctdDLafrFFYuAIkYTHAbcPsdtOA-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

The CSID latches a free-running timer value for every RDI at
start-of-frame, a timer that keeps running across system suspend. The
driver already enables that latching, it just never reads the result,
leaving the frame sync event to be timestamped when the interrupt
handler gets around to queueing it.

Implement the sof_ts operation to read the CURRENT_SOF pair
instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
following the reference Qualcomm Camx code which only interacts with
CURRENT_SOF.

Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
directly.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 429576b108c5292888c527633d9ac19682d06377..858330cb1e31876fa8391957836a458289f3d0e5 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -380,6 +380,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
 	return 0;
 }
 
+static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
+{
+	u32 lo, hi;
+
+	/*
+	 * The pair is latched on SOF rather than counting, so it can be read
+	 * one word at a time without tearing.
+	 */
+	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
+	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
+
+	return ((u64)hi << 32) | lo;
+}
+
 /*
  * csid_isr - CSID module interrupt service routine
  * @irq: Interrupt line
@@ -463,6 +477,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
 	.hw_version = csid_hw_version,
 	.isr = csid_isr,
 	.reset = csid_reset,
+	.sof_ts = csid_sof_ts,
 	.src_pad_code = csid_src_pad_code,
 	.subdev_init = csid_subdev_init,
 };

-- 
2.34.1

