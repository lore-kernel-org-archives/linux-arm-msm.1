Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026568;
	b=07b8ES8MgUlZX2T2GIKEHZiH+ih9Rn+3bPkOKGSqzay6JvCq+wjrV3J5oSFIU7Bes8jv
	 s+a9xEo7ZR29SA3MvFN8tP5IXiXbf+v0TzAfkHL07UEgs1gwv686sQ8oCIhwxj3TtJXEM
	 HI3dhkik4E0zyA5ZU/C+3Fxfp1OrtZL+RK6P2fDRf7EQniFRlkVGQnAE30pwQGGaro2v1
	 xCa2AKVrjrNWkjgPltGmhCi6IykFFUwGqs7wazp34h0bSrN9Pegp571C0Eg4Lr96L4+h0
	 y2PLM5oVcnW9tTAIVY4uC3zL+RizeO4OXL3HnVdRj9PPbqfWTMzc1WArly8y4FLx/hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026568;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw85OVSNK04=;
	b=tcSMnkhN4/5AQseoxBzyMGB6x0nbt+VFg8QA2nXlGbAxLs+1zGb4dJfYB5GJSNGnqnQW
	 1THEMQQk4MQj2l7+TwNh/9VK3/LdchlZOIngkQqJUG03yHC1Tr8YVlaFq1ESKnOQ9uAPi
	 V8LZW4rEgLatPXM89Y+TH8+Jl24yOjoqQuLC/m7D1m5y0wfRAkykSmGT0l2W2EU0z1gPU
	 FUfeN5kdQwhTdh42KpLLgpqy58Xw46WejGFVDwazeWYU6nCYhfp49cY15OnFywOf7FzYH
	 R0cL59B0m+AoXWwQtyeCTOVhQ69B7nxlEOqeRQgN2D9H2Pi+VrIb0MF3q8h1zfrB6+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aikHQ+bs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1Jkt2zS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A48606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aikHQ+bs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i1Jkt2zS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNBSSw82652877
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw8
	5OVSNK04=; b=aikHQ+bsQG8kRoQVCSw7gI0bdnqx4sp3blaYRpgHD5dT0oioQKc
	xXakGFyz7F4d4zViy8ubQwxBytB1Xv73Yy7RPQAeCxciJAEW7WILb2fjvf3hNk+i
	BCoRM0gYVuSC4n9ZX6Zbcbkc4BPSBzOhIhxVzYrxYsfx2ZEVYtRhCHdhWzgU/X+D
	VAKqbHtMXIMa6kbhnI6lK7It2VFHYoAPzcyvorDXpBCmny5rPhsaOsfESlzh3ch5
	ZuECNo3kNCUYra8u2RigEQkrH1EUW7pAmGdRQTEt3HnJt6Ot0wJhDMg0VKEC5Qgm
	7+QeRLXMGOeVQvXUfdAGtf0drDXDMTB9lKw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8vqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:49:26 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f586c53ab6so20368345ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798026566; x=1798631366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw85OVSNK04=;
        b=i1Jkt2zShqXHo/+RCdAsSl4CDK47iuCbTOC2bNvDivksBIbYatfiMBxXzkj8ReqbJG
         gLVU5qGiruNZ+kmaocp7aHYenDvBYLmjn0aTkA5XIFUZG1rtdwVMOVvWRCCBu7qpyhpo
         S2ZGGKcsp06dX8/HxN3ZSpyVzbO/FkL9Nxiq9VYwFlI0mowHXX2TV6lGp6tYG5dntNml
         hsnd0CG20mrNDSb8Ml6dYgLtR2d3HXxeZ8bFZz/DI8miLFXtP59K/RE9587UJSQ3JI1f
         N4oujVkS7s0GtvSn1uspHDIFGJfEwL1b1nIxATJupGhYbwBlfXesgriJFMkQnKfrp0hA
         znbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026566; x=1798631366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6h9M+761lfwFimwCMquegYcsmtf/iPvUw85OVSNK04=;
        b=NoF2SDrY6W5Bt6++lbX1HpcTy731zTysn9dGM9PB7Pax5QTubz7nlAAT4enLfYizLr
         DW64EVk3ka1S1zXX0vfRyOu4o7XQmStvLv5LtJgs6P8Uuf65TUFMy4+lXhA0hExcEUzf
         kry02eCOzvCbjaghdwwpj4LEHJgDLWM8uGxXpNxKFmdy50bVX8tow5ZHu2Mm0Q01q6c3
         PSnZe1+zZSLlT3gLrHTBINqEoJLczYiRDxBFWJaPtp4oPBCL7CXDc0UwFw+mGMyGi0lC
         6PrikkiSQ8m83nBN1iPq8JJCp5CvzTDTriGA4Kzm1BDbcLFW6S/zulAp9jtmd2Xx5LgK
         ngAg==
X-Gm-Message-State: AB4q+uF1nAUrVZ63r6YVXyioJ0wLxA4lE4qTaj5OxRPD4cK17nmf4iuH
	v1ELhMsDubjJ4pL0rOI8PoG6jc6IqIvd2HaE8AGyJp5tH5jCnybWR3okLH2JOce3cUNBRX4B1BI
	S2XC2In98OhO7LfaPISMpeW9l3miOxbqhJ9LR9o/GItMal5ruAAoB58KlxiVbn7frk0eQ
X-Gm-Gg: AZFdTZdPUe2ZQlXc8/DroIcYNDhCNjUtECTUPFEiHlDbB0AWDaoKu9jB2vWk2LhJoid
	Bc4y79SKJWZqEkzqxO6w1bhp1ZCrj49kLreKxw6TDgI+xxj9XBvqdtmd9Lc0n+4qqhRFxZOZjYe
	Dbz6mTV1mCNc/b2zMENpucb48t7qA3L/AqyD/6+HRHXbaR9uPuzcQoRREw6roOeX7QAFBoNWkEa
	rkJUQ+vo7CZduunfWG1XtAzhT6SBYD0IikfbACQL4dJCWKF8r+czTOEW+PCGMFreDqy6HO5T449
	Zf0C8UM4CKfuFpCt9uJIoYCEJzKk/8y/atzvyoqjp+duUjZK7a0CCw5a3zgbqcTSIJDdLXo0STa
	4VM0MLSAlrjryxQvi+XOLGt2DU6XQNr5AfYfresIyPNVA2evbphePqiEs/XGuWB3jKQBCO76NI/
	s9cjlGViU95WEMkAs=
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr42736775ad.24.1798026565951;
        Wed, 23 Dec 2026 03:49:25 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr42736635ad.24.1798026565446;
        Wed, 23 Dec 2026 03:49:25 -0800 (PST)
Received: from hu-rdwivedi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm92795275ad.66.2026.12.23.03.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:49:25 -0800 (PST)
From: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
To: mani@kernel.org, James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
Subject: [PATCH V1] scsi: ufs: qcom: Add qcom,nord-ufshc match entry
Date: Wed, 23 Dec 2026 17:18:05 +0530
Message-Id: <20261223114805.2357464-1-ram.dwivedi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX4Pe/varZbA3H
 a9wE4xNW8INyLAc5njKBziHCNIIcZaZqFDq2FHnE9UAHHdFeGZa2H9ToHZnky2KvIFozQvrDGAe
 Sy3cptEZ6B9dNpcraLK/0D1PVtJW+WI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX4LOvk+fgEQ9u
 PxgxxZrJTQchU/LpAvdBU4siQx8T7qszu5BUavKj7ZLc19o1adFI3Dvou6F+3eC+GstO9VrEJTi
 izzs/erUfjfszAypT4jEAHpmUdnolIUpaJS4AjHGPylbhD+K3/4KuMoqQ02Wfhh9w/nNYFUv+2C
 zSJmraMLN4jLdPvOEZb098edrNyc8e9jzUmfFGOWHdxDG6lPuqV4mgQi2YhlgjEzeH7GkghIin4
 dgsoWJtKzvSDGzB2ZoBC/vmZ/2kwY3h08BYJoUVcgKv/L8CR2f8qm8wNdauQHVayRoW7Tt1oSrb
 VTkPftiGg82ud3yAcdpdFrfdWupGuV5yXBaeNBsbXAkkm9zfLxJgiZ/hoHaBiuOkO6XnUSb4fxD
 /TGQQclwZFoKYxWHZx95gBsmqMuS3xCVIQMKqQkORP2v16T9axOgLaabASBZDNtlM67tneDBVOL
 Q/P7zg5G0f9QBhm8eVw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2bb546 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=wrtEPkx1dks8rp9XLpkA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: J9JmTWVRqW6B6F6jYXcVEPKYPbyRqPa2
X-Proofpoint-GUID: J9JmTWVRqW6B6F6jYXcVEPKYPbyRqPa2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230044

Nord's UFS controller does not retain its PHY state across system
suspend. The "qcom,nord-ufshc" compatible string has no matching
entry in the driver's match table, so no driver data is assigned and
hba->spm_lvl remains at the default UFS_PM_LVL_3. As a result,
ufshcd_uic_hibern8_exit() fails to bring the link out of Hibern8
during resume because the PHY state was not retained.

Add the "qcom,nord-ufshc" compatible entry to reuse the existing
ufs_qcom_sm8550_drvdata, which enables no_phy_retention and selects
UFS_PM_LVL_5 for system suspend. This ensures that the device and
link are powered down instead of relying on PHY state retention.

Signed-off-by: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..7744f9baac31 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -3063,6 +3063,7 @@ static const struct of_device_id ufs_qcom_of_match[] __maybe_unused = {
 	{ .compatible = "qcom,sm8550-ufshc", .data = &ufs_qcom_sm8550_drvdata },
 	{ .compatible = "qcom,sm8650-ufshc", .data = &ufs_qcom_sm8550_drvdata },
 	{ .compatible = "qcom,sa8255p-ufshc", .data = &ufs_qcom_sa8255p_drvdata },
+	{ .compatible = "qcom,nord-ufshc", .data = &ufs_qcom_sm8550_drvdata },
 	{},
 };
 MODULE_DEVICE_TABLE(of, ufs_qcom_of_match);
-- 
2.34.1

