Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693015;
	b=bIcSkH+Pme2eB18MgOa6bsDb9Ud9LzPbNigUYunr4bSTbregg8coU17lLEQ/BupKTimm
	 PQ3Y66sYtWsh+Z8gSSGoqeJ719JP0VcKeyZIObMcywUSgZ66JDrerd3dByiaknzUt3nfn
	 4xLFlZCVP0/mbz8ESLymaJEqxuYWE+irYcU6SIBrzPNyjiBgXemc6rRQ2cg6P8D5cn1+3
	 85FmTzGZjwnIB85t3b6YiI1XnNNbChILjcqt7Fmggd34+KqmMWfvww7U7zaGNHunlbkdw
	 6EOYTS29AcKMj0xOlQNtwT7mJYx8H71TTNQDp4kHvF25StEwqEZbDFwdyEQyif3QJjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693015;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
	b=rjjfl4Qeb9GZBbaHB7LuboOIi5HKlvRbnWjCKoM8E61YXq1+4+ryNSUAULxPrkncgKfz
	 t9OmlW/aUqOYNk2kF/hn6bWseF7F2VmPdoDvPpE696yNEV83fGiz1SstSWPW/sw7d/G70
	 nKAGYMgywWtLdrF124s50Ignqt03s6xsXsnwJ7i0pyFvRhdlaM38xdGLY7jQ5tQ6vM44W
	 YswEJ4/LTkF0VxJRyOJRdJJMKcOMLv4HUiTUF4JYfk/xdfBBH2wPIxTM0idJhj6zdI6ru
	 nLWZZyvNDtf3C0m5IxrcBuZbFX/qNFPxUX6Ag74Dh6s50LXP9/ax0+iyY23RVe2fJoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kycTmtQZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDa2wrZg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E5F606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E5F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kycTmtQZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDa2wrZg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26KS2876059
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=; b=kycTmtQZ1KlOEz6l
	Eaq+w1lD6fMHdvH0VVsNrf2toCa4d7F4zL/LJH+1G27WtnxduQLS7z1nDEEZAV3E
	0g0pDMkb+CAcf74e1NGvs0I9Z7e6FjpSWbng4jgNIus3JrnUOGUpU8UQYmAHFTpd
	sLCvzJoGNczQdqkwSTixnlgdLpADflWO9UpvCufFNDuEQLCaretEsKUCuA4mYWl4
	yb1CVNwCwGq7Ke6eVYZjteQTIZ/q6TiWTpKF8ptqduwshve+h2kUqqaXtRYj/Qzg
	UPLKDHG2MhVeAnPwuXzu2O9nYTfKZtPWazSeM/hrWZFxVmTzpHxH3nSOuSU1t1qH
	4g1NCg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1sv4u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso6706743a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693013; x=1799297813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
        b=KDa2wrZgRFGxoynuvcUyJaO6dbprgMO5KACLLPNECnAiZT9zSSBK+YeAqHzQv/ET4U
         EUr9vH+f5yD6Ix0e1jLYwk2FuWlbxX9FlOrq+QnE9ZkUp9dj5McIvAJuYaVOHjIbyHCj
         W4AyebfQvRcKiEEEEUXqdmt47t332hLSPs5C0PAccVJCM3lqjvDRomPyJWOWSATW2N3Z
         YvBqj1CmyRk9B2hsBsAzYjnXulAIyPE6P9xXW8DWW41dLzemY62m4GrVKbWbqb0zG5fC
         mUuIEOfwJnJWjYgcRYenjcaElJZwbQiUzQlkybzDGjG8B3Cn3U6OK+PpUfQjya4ksFK2
         1Lhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693013; x=1799297813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
        b=BbKP5cVe8wudtp5J7i5UyvxeOnYURrpMCcRYTqzwdjLcw91/3V+VutSgbtz1ce1R46
         CBPcU/1KLPQs9aKcAp9n+cjUF7OM3JZpG8cHvsjPodL0BgIoew1DI9IdPlAiiseIdqnY
         t8MwMXrGtRqadJGMxZfok049SQg6inKhBX9DVAvcD9Wcv7J/gsN05wspnegFLHGKfuQ/
         h4Qj+nxi5PmvgFjlp1GQSD/OwabvOUGkei5PD6Xb72vMm9Vn++S5lyvMAksHLBn3BiTc
         bHhglUr/UVKRtl/fgTZO/mRCAk0c/ComG/QKhDvGZf+XvODmFPwVf0YDVE3huDkclpsa
         GjvA==
X-Gm-Message-State: AB4q+uEvkb9Pc94jshG9SSw9Bssalf+gY45ZDxv36wQTUIGsQuzYNFBa
	lHUiD+HU3tcJYytwPKlJHOrjvDTigBFKAPaDXxmRkYgj4IXGO74//xZ9E9EpuafZa04+HKOJs0X
	VP+vkibEl/mPQF5df0y1GJRS19KO0tDk4lhaB5rWZ8tK4GYtZAbDou3B2TuwblCa6uh/v
X-Gm-Gg: AZFdTZd9P167KMK8UwVn9ChqT7FC73Up8rE+9fJbT7bZlNZC9eR9X3CZx37JQjNwuc5
	SQa01KYjvFCPvsgkmCIn71C5r2a9bDLUVDo46RDk14KPQ99gXrqk6PIsiT+K1qdBH5WPhjAYBKg
	Zjk96SbHyEpAJf7/qjzQM9TcTLkDXFkebKKoSWJv6fgYhc6hk1nAc3SHzL4BEINBb/w7OW+Ety1
	B/WfTZArfpg5hGF/+SxzHo4MsorNoZ94ien7XsfqXBKoxDBB8OhGmvt0jlnGLGgrZFakTyMZ2Ub
	bIvrzNIJz4HbDDY/6Q9yKxpzd7VIY8cfe4iwuf5auD1ww/dKKGDVq3fJdg0PFSw5Q+EDilG0QUQ
	B2/fOxk1qDMifj52ut2TiHVoxYvNOFVmDu3JVANNJ2hTagWrBtHwBbsnp2exLZ5FclGN48HvFTO
	6gmWphMys1
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id 98e67ed59e1d1-3bbbb49aeacmr20877452a91.47.1798693012790;
        Wed, 30 Dec 2026 20:56:52 -0800 (PST)
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id 98e67ed59e1d1-3bbbb49aeacmr20877434a91.47.1798693012308;
        Wed, 30 Dec 2026 20:56:52 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:56:52 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:24 +0530
Subject: [PATCH 02/10] drm/msm/adreno: Add a quirk to identify the
 secondary GPU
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
Message-Id: <20261231-nord-gpu-2-v1-2-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=942;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=IS2wcI5Hdu8j9tcxAP9lk8lfXnIQQVWvWdKPZPjylXA=;
 b=ZoNEjfm8fHhr62Tzbs5lQ+HzXuL/i2w/PUZWd64afn3LJggA0H0q5D5M5q4NHMxLWObzNdT4N
 Hi6wKR1iXT7A5XubxCo4Jad2OI3gBDBGKnkJ9l+wnjIkubxX0zvr9ZA
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: ZZNzmnPj3wWB5nbk-KzS01pvigF-Pi7t
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b35e095 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IIenXdp_Hmooo1PE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=NjmM6LbgiZ1afzjyJp8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX2tn+mVMvYSlG
 2InEkkyM7f2sxjgUo2I0XyrnTTVyKacTjim6n+Lk8S4L5GilfCJZNrDpzIwuYHFYDngwvdqfDOd
 XR3YYmWjMXlGMZ0TswINAd6G5h9QMz5ZDVuIMTG8wOzSLsf7BjIkQTqw0E8Hu0cXJghsKUgj1jr
 3+KTrg9hqOaCjgX7fkRm34P7QW8zs9PqOyUl2idQiTMNsYGvvYDw0YjkFSw1wIMdcr/45Aw9eHL
 lkeMG2rCv+O04wtdp/RvSbQ7RoZqIUQyakNHxyW+U8xJCd5+YFSA3N78+20aM6iUZRTOu7TbZMq
 4HRK5st2ooF9tw+y/U04P7ebFqOF8lMt949V7xoG3XHxKQ7LUwfC/67MxTXr8Ee2Sm0gJuz2JyL
 E5/erVeEbejASkHuIssVRqlZewl75eLfceIfaGARCGRzR/d+0LfoLLVcwu0hVJIDxkqA7OOjER6
 AJEFqyP6cFSFsdwYJqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX5BSyqjNyZX7t
 5nNSMDznRz2abAGSo4lGjNEmyh7SjRNrUkvFSEc5sgCmt0UlMQci5XdWUF8xkj+vCTRL0rdr0Dh
 lBvX06k00xFc0rEix7o+x4SG08fVq+s=
X-Proofpoint-ORIG-GUID: ZZNzmnPj3wWB5nbk-KzS01pvigF-Pi7t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

On a SoC with 2 GPUs, the secondary GPU can need different resources
than the first one. Add ADRENO_QUIRK_SECONDARY_GPU so that the catalog
can mark it and the driver can tell it apart.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 51fbce50e2a3..3f007eaff9cf 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -64,6 +64,7 @@ enum adreno_family {
 #define ADRENO_QUIRK_4GB_VA			BIT(6)
 #define ADRENO_QUIRK_IFPC			BIT(7)
 #define ADRENO_QUIRK_SOFTFUSE			BIT(8)
+#define ADRENO_QUIRK_SECONDARY_GPU		BIT(9)
 
 /* Helper for formating the chip_id in the way that userspace tools like
  * crashdec expect.

-- 
2.55.0

