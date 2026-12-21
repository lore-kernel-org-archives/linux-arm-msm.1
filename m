Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866463;
	b=GZw1buO7z8tVTCFBLWVPMPmSV4+iAj6LH9Ed0tPSKPbcQVzekgqrEHtWrOPU4PXiRJxA
	 g9uMAojpWCPqCJ4fWGfH0vDyBlam5kp7pcXIlJ98wm3oJdJ7v9dmv/RdXH083ukBOs/Nc
	 wO4jXJPUaycVVgLEnqX1qWBlmz1Lk6nP6j2l0b4hLF5pcGIZimI3R32qWy9zowXQcHHfe
	 IN1m1CtYmD7pRL8wScWyhdERxFH0rDE3JcLQreIiru/z9g9xLmka1aXlThyaUnL4K+3Nu
	 iGTed5OZDXUfgGZex/UWs7X7kxaRu5I5ByXj7Xs3PWBb7Fom+p/7pg7/Zo3D7yFs6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
	b=Le2k40XNKG80lLXGE92Q0Jsto/PSkj+Gnrt4EIFZV0Iun/I8OxPdRvDFTBXPe4KebJ+w
	 KLeUU17lDOaYpUknmeuxBS2adhHBHrx3U5g1XgUylyVyiUHfkVGB/Tk1E/ETLxYsuzJjN
	 4+yJaWOym6LWPbzDxpIYsMdu63lKzqpQc2JdQ18CM5QePgrQxbfXWF/4jFVIxXqZIkcVO
	 6OpwCQjOeTXk8tLPbfxIppBCDHI+NY5I+2FseQniRdgaYAHC+HhH6UFSzWGO0MtUjTpUB
	 wrAKTFPw4zMLVkXiW+zmNpv9ze0w/Ratjyyi68rLJqxc0BwY7qk11fsk0ttVdrWKjtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQcqAovV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F26B606A33C
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F26B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lsueJlFs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQcqAovV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVBlC2349949
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:21:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=; b=lsueJlFsLaAIJ9oH
	bBFHK+Zzn76zXGEb6yphIe8vlsiuyYqiZws3LGDdnMxHWxbESFOhaoe8DhhlHRmj
	8Q/yb84bDj33rXmpXvG6bMBPvRy6/XF/BlEt8iwK2j2iFPtqGj7JQc2d/Re0RbGo
	hqHG3rwTN5NgH89j92SY7COAldiSXM/h9ElRPisYgJxO4KP2a4K5/8b488trYA9N
	N2YvD0sqnzA0GWPscZuWJgBCBckk9Y+6RtHAUmGr9dwHyT4uZdB0G0HRjo5PWZdN
	IjPRzDNm5XVyjKEmTMNJih32ulW2R2nY03pgSWrBEkTw3YbUSqEPSBx2Y4xrpIwK
	wDVkmA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9qkt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:21:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f747a69ac6so6100315ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866462; x=1798471262; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=bQcqAovVLi4RyxSOebL1c2cxhnhq3QeZU/D4l9oPlfU3cqfplh8qNIa1dedu/mMuRT
         +vif6I7XOmvWbtPD/2cBuQ/qoxFeCSw/K9Jm61cWd4h8Sv2vLBu+uZsPbHzcAEpNnZxf
         02YWL8ppMMZfSNtGckMDvBvc5VzhsqVorw0BJ4e4MuiSbBwcHNTihfUmHuSSdS2cv77S
         9jl9+rSi47jr5uHo+Ks/Ot7rxLov/HWt9Ro2M2+b0BxHdL83bVTW7n7ACc+NbV914Ciw
         DKS4klJO0iNZksQi9cgPe+Kwn2uEwkcYyTSczHfsTMCbFayZoABNaJEMXx0zpULvksuS
         HXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866462; x=1798471262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xm8594ho5MbWezF/RhVw6zmcQlEsAZOoi/ugdovxmw=;
        b=Tza9yqfBgSwuANs8O43QQfRf54HgJpjGis34r402W/+zEipBLGzsiZPmKUIUdwRDna
         1zkchbXH2lXVuqZgPUa66jI+xwDfE3EQDR84EcF2xoly2sFDiKVUWhyicN1Bd5XuEjHS
         vtL36nK0dEHURTkGItwNH0hKw8Ydl31oBRURGplZcnN6b/rTuptO11RO+57JXpzsPLwX
         ezzQOcVISJoyj2qn1q9CQ1uD96rRpW2bRhu5It9KcicgMxVu6sbGUz+mOqL1FUZ/KI8N
         9c5zdAzsH335xA3lYSsltyQwIlAGRTw0ElipGufrP/QcewTAmy0NeBXls2niKYcX6B8s
         vtIA==
X-Forwarded-Encrypted: i=1; AL+hErEb6ulYrwV7fqiij2NzU/TWbXd/maYfEa1BGwlRSDQCIDJBhQT4rcc3Q4FIFTNNu1TeaGo3CSb9dQnGk2gk@vger.kernel.org
X-Gm-Message-State: AB4q+uH0DMkC4/noXXguntDV9qy3FBi4sF0lZYbh+/fWg7YK+zshs14s
	Ghdd8ZPhQWt2w+0kQn9cocRst2ngXiqPUCUPmW7vW9cIgspE9kQpIAJVzA4fV+wyqxx+jxISBWE
	TXIowWTwRu29uuKG1QhFNdlo52picH4TCpjH6ofDrrbw8qbBTTHjJc9kBepuyS8XiovdE
X-Gm-Gg: AZFdTZf2NCcBqK/JVg50n+ET2iG6T12CaRPM0ySVg1vlfTzs5q5aW5VWdnuZSbDKXfM
	/n51MGe0FXOVnuNhj2cEVYclbIszfq3pPCzzxWJvvkSHimiJQ2sxlVd4x8C5cRUHJLYOKprEURb
	kNDJ5Fa2d9joKE14J1ZyogZrF64iyPQBNPrI5WFkhCLVA3voNYm2TC9hbzKyJXLye+AYQYR99h5
	7QGc/9mQsWEkLnqkNk+dls8EQ1QArpjFOeKSLjlGmbk2aectc5CpKip8lFS4YJdaRQqHfi6TSMz
	+nUwvi0vxS4Jrx6JWrLJ9Kdg/OaN3lk7OW+g83SYM7c0e6KVvn81FJdNlqua+8uPPV0Q01NS+fc
	rCOPri+ivj2D6wVirD5WG0gNCjgeTEoxeFwwe5mAEiWERCx9BGDf8Q54c0aAIpeY9WFpkVXWc4l
	4+UreW7aOCfyLtUpZx
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545595ad.60.1797866461690;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
X-Received: by 2002:a17:903:983:b0:2f7:2a25:633a with SMTP id d9443c01a7336-2f72a256606mr29545345ad.60.1797866461187;
        Mon, 21 Dec 2026 07:21:01 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:00 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:35 +0530
Subject: [PATCH v6 1/3] tee: qcomtee: Register qcom.tz.tpm service for
 discovery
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
Message-Id: <20261221-tpm_qcom_driver-v6-1-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX9QJ96AWRb32l
 djF6O4qB4Nex2z34cotlIWX7Me0LIwD9A4iAhe+xSDYG0T0bLJBd9jCFapnXWkM4UnTOTi4qyPq
 I0JHbMX8rkljjEmsGHAbYMU1M3zNdD4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX1LU52ROf3HFh
 tPEJs1JMIEDhNGHTMPXQ5j6mx29BXoMlinS7dmiepSqa5TAAoNCk4lO0Nox35caobrZpaZR0YMB
 FLaiIfdp26R4PUgUgNg7dNLsc8TWDpHvbq/r9lQXJW53bbyCnLWeHi85xh8fDUsj7zyRPzNmNWu
 1uMsAvM1hYEc7QGJsnYKMmx2Y53mh/eN0QZfl6NCiEK/8bfg3ZiywklS5nH7+WLn54dzbVSAEOg
 i86Vr6mYT8yXX1fAN54hBEg+y3yeYqbtR0fNnIYvqUOAaZf5LlRvsS677p3TinrOc95iTE0dqBh
 wmzefD74EISrOGaD+B/psr2CvFrXbJrV8VVQHn0Nd4ntDeE4Td6GVB4iR6Si72jX8ipxF3QwUx+
 7B0a0CdO7IM76lYgK9ILIFM61hNxDdin0qnq+dbZKVJAI5vLzWOg1Bn9Wa22NXaBpqK0n6vAGkf
 l3BpjnFh0ynThot9QFA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b2943de cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JgD-YUzshqXqmXQyjHwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: fNS7O16z3ZiqEJlP14MLcofXfZPVKYfK
X-Proofpoint-GUID: fNS7O16z3ZiqEJlP14MLcofXfZPVKYfK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037

Add "qcom.tz.tpm" (QCOMTEE_TPM_UID) to qtee_services[] so the TPM TA
is enumerated as a TEE-bus device, allowing a client driver to bind to
it via its generated UUID.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Reviewed-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/tee/qcomtee/call.c        | 4 +++-
 drivers/tee/qcomtee/qcomtee_msg.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index 96badaf98795..0c9fec95c9aa 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -747,7 +747,9 @@ static const uuid_t qtee_service_uuid_ns = UUID_INIT(0xe1b48857, 0x6154, 0x49f9,
 
 static const struct qtee_service qtee_services[] = {
 	{ "qcom.tz.uefisecapp",
-	   QCOMTEE_UEFI_SEC_UID }
+	   QCOMTEE_UEFI_SEC_UID },
+	{ "qcom.tz.tpm",
+	   QCOMTEE_TPM_UID }
 };
 
 static void qtee_release_service(struct device *dev)
diff --git a/drivers/tee/qcomtee/qcomtee_msg.h b/drivers/tee/qcomtee/qcomtee_msg.h
index 9278a361dc70..9fff9dc5fffb 100644
--- a/drivers/tee/qcomtee/qcomtee_msg.h
+++ b/drivers/tee/qcomtee/qcomtee_msg.h
@@ -106,6 +106,8 @@ union qcomtee_msg_arg {
 #define QTEE_VERSION_GET_PATCH(x) ((x) >> 0 & 0xfffU)
 
 #define QCOMTEE_UEFI_SEC_UID            413
+#define QCOMTEE_TPM_UID			81
+
 /* Response types as returned from qcomtee_object_invoke_ctx_invoke(). */
 
 /* The message contains a callback request. */

-- 
2.34.1

