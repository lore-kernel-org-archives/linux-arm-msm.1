Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826141;
	b=VtLk0HmvcE+wRXozNWa2hbibI/4riVCqPF463ac4zTt42mES/ya6zw/0lPM1yNSZ0Wye
	 /ibn9laWfIUHu5yEdktGBnoTjToh/+dHxxSrpe0cTC9MKcrk7Q7NtMRF4uEUWHIgKFcnd
	 X3b2TjG9Z6oVHGwiHzuEcVsy0jmNVEk1qQUSQebaC61TYWdYLyJHpBCFDCs6ZasEfl80q
	 DxZedMDJTUYBMkRWWCkkCYaGG3WAZtPS9GfZ3fYSpipZ1S8EiH1ItJTiCcZl74R9jXQ8O
	 jdwPM+sj7GdBboDz98wsVwVNXmTrNgeXd5tc0/EAog7oibjuNFdF9/skBQOYM9Et8TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
	b=RMFyT7Uq8eqxbIEAn3u3dlAwLqTeqsxDoLCHQAF0nb9w3B7oS9+TCCRIT0o/Dmdd03QI
	 CPcHWsRv0KF1prAAmA1hJqIWN9BD/+8RojbcVPOu1S/pGIxc6qy6CZhYiy1kZwqD2//Di
	 i4iO7ArJkMyBzqqSCcW+Kwz+NSt9pXsD36Ge/GrT/MgZ46Qpo6kzVg4AvXPwX1uTAVsO+
	 14f0yutLZOb7YMcq7xMVGGyW9nqrXXhl9QzzJDwMMy4CRKUwv2ijBi0J13EmsdHkHWN4T
	 RLTDKsbymZ4jba7034u8WoBXklRfSLuvoom5LYtuTeFw5YYScsQ7rIyhRlNwDznBhPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HyU2ZRIz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55B0606A698
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55B0606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HyU2ZRIz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkZV2234393
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=NsQHQ0Ntkq2
	NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=; b=MM35xoZXh+mP+aGlbBz+JuwpDwo
	iQgwlhGHAcbFwTz+tHyjkk6PW1wL2llmKORbpAEb1GFSgsgyI3ZOE3S1RVZKn9Pu
	j9Ti6biJAI/9PJH8RMifWVbGvca0Whyt//Xeq8S18PpfCrGNA97r34mP8RMe3NzM
	kwYNuT3Oy6swT138o2kgF3N1hfXt8u8Rj7Xr7lYeyLuAhErmlIOgc4PiMvMuVbqk
	vRSF8YWD1H6bev3c3GFydlE6s/dVLo50PISC3YScPZ7ssMLdMDE0dRGPkTeuYJW1
	ztT0yZGzBJ2YoXzu6WQImF6qNomWIuaKQZ184Y/3tPHJV8HYwGEGOFrrvNg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjqpw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:22:19 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso10413655ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826139; x=1797430939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=HyU2ZRIz+6Nu4xzrBTPAKoAiXn+DiGC/AhF+ow+e7pagg44Ygq241nWiVYrQZx/stI
         eLLHMQp0KXSwQ/gIN6EJi06irdR6k4sXkWVGBbMQk7mdf4nCRLS+wmbljkTk4PC1sN6d
         xN/S7+QkxVylhfQUnP6p1AGhfSURPjKINe0otonARn0VY3qbN91wW7iiIQ97rWzfIXa7
         uGHgJZPby1MEBIvRMgJQUraVzbIa4tFX4BxfYz3vF0LfWM29iErySLc3RKOOWo1wgKKK
         FdhK0krbmpT4rJgy4P2mNITRXBIaHrAni6LZsNhYFrIc/KmmTUWc0+tC6ih+vJpH26gA
         m8IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826139; x=1797430939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=nSmCLGy8wUlwim9HLXXonjz+Tw2TuWlup+Cg9pp/oetj7vHSlVbk/jAOYxWar+peMo
         tp1+rN8Zcgcz88JZcz6NMqVX6OcdzrHxdkA0lDhWM92y9Z095RdOIZUlLCQ5g5fLS+3D
         thADd6+fydv7fwrl92FMt9HikumbwR0QUB7VpZuCPpAX2bEmXGVqmb7Xvu4fqTsvlRQz
         Y8oapjebm2wpLFyODw05OG1ak5Y5oYffGTkKMBDXe/3X6BgKGYJBIk8y6jAiSJLMYHry
         ruuGexVKVR4YaDvH1QLKWC+x/KZQGNWKWI3mDek3YBghqpEJhOVa0t/drfTS0p8SKoYl
         TBjA==
X-Forwarded-Encrypted: i=1; AL+hErGgN2LixLPzVZBRGS70jP8Bw+OI0N5x8KVp4cZAaEDsar01EKNc8iRCXKw2iEicsDoAgwPul2Et13Bk/BhX@vger.kernel.org
X-Gm-Message-State: AB4q+uFHMjCau0Q73rvl3KuFYqOeqq10MAebxmwTnNd+bxl03qWaGl3p
	pvRvB+GzqqK2kypCghWnRnmO+bO/cA4k+mKiG9JcC2DFbJgQF5Fmi43FtODdP6UIFLBQa2KG6VX
	kE5WkrhbHvx0IeHdt5kkxKe3CJQ1QQowiPYY0zHqxEhUTRpgq5DtDV35qatC1MPzIITeb
X-Gm-Gg: AZFdTZc+SWngQfr7DFinmMoCxkYvGmvWI1JvVMoGwUKhPM+EbJDyYgZIMTEcX1Lbe8D
	lqRw++PtbPpdMmPCyMuzGve8nXeeAcYfZmh7Ac0+9JnCRU759cp6u6nTxYfu6p+RlKkBwGpJqA0
	3Cd//4RHw2ZuhUmGs5axVk4VA/6G676WlfTdHTYbRv43znhpF6uIAiC4jrT0TCtDFj6T+0/x2DS
	35Agovnw+pK8luOQNAwFFQta2hCady0XYeNd79vSeSEaC55ZwtwTkC4v0ZGgJYbALFffwjllOLg
	VUMjdZNNA9H7iSxUPaCyeRg5LbeUK884hW9kVNUEARKC84YXXC0Gj4FDfG8faakLA12HT7n+Mag
	mzdGbYpsBG28exX40UmaZ5tBp8ox9peK3NNMLYbPxGSLsDnz9y/PUyJl/SjnUqeT/rVctA1+Iwk
	km3Gwk2A==
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154935ad.51.1796826138563;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154515ad.51.1796826138013;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:17 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 4/7] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Wed,  9 Dec 2026 19:51:49 +0530
Message-Id: <20261209142152.3389756-5-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: yIUIHVmSSweDMUt1Eo5VUNtjSugXTLpr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2IKC1bYAVlEQ
 9Evagz1cO7X1gkYN2wzwS68Rc1UXkq0Rrb1IuKAAhUmw1v5eT6bJxiZbfwRo/s10w4jxPK2xGlr
 hn+urF6NQWYGZPEuFP8K8FZZAEHV4oE=
X-Proofpoint-GUID: yIUIHVmSSweDMUt1Eo5VUNtjSugXTLpr
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b19641b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=IFn2jvwIVmFqnHeiHmEA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX196G1HjJGcGG
 uCnX6AIDN/zy8ViTfjjUqBgK7YNDwYTx4yLtH+YIHS5Dpxh5Q4UrFcXh1TQF+Cw0sP2M5K2jkkT
 7v2BKIjzC71XSFZi7aOukEIalSXbkts9BzeeTr12HNeK8scS+VvaH7KSGAZFTkib6wC6Uxlr+34
 fT1xuTZTxnmTHZ6TKr77ymdo5nLdh+TxAN43LDcfaFgzxm6xBr9M7SmAxqFJ7GdsPWtKS25TQEg
 vdaLbF4yd/w81z2FPYqVG0NDk0FHRCmrid+91ajwmTBYCLOYiVSoe7drsq39r+eYclyrqZW5OQw
 fbHnbZLQdNfe3yGJ47k6oWx9GFSvbXX4v3xqdicRAQIPGA+HIWUACnHnHrICWx9HzGUe/7QLvgK
 LqOeMVzbg9qpk+VxUo4WHFNr1ViuEtQDKiJoiVllKCUF9npWHpECqIf25IE57V41u3pnHvaIHpS
 IcqZb5CWLfmn3cDUxPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Without it the PHY does not see VBUS and the
gadget fails to enumerate after resume.

Re-enable the override after resume when the controller is not in host
mode.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index bc2549923ec5..f718460936ab 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -487,6 +487,14 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg) &&
+	    !dwc3_qcom_is_host(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->is_suspended = false;
 
 	return 0;
-- 
2.34.1

