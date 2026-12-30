Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649596;
	b=zzm+iKD6Q0Ct8QyNwYveykKT01u+H2agoPdNHUd2q03812fSGRAnxraw2y9YNvqFW1ng
	 w4WlWXOZpmeI7tAn9TmH6Het0Mom+cSx3bzyd1sslq6fgQyGCP0r6Wnc27CmXZyCM68Sj
	 cgCvb3gxT1nDqoXz2ijPVig0SmgnrjH38R8mn1YmbkaBpi6jsqhdu28H5tLcqTq/R65so
	 UVbTickhjCaqPBDkbR2YEah3oa2eBtyjLLcAxz4faeUbSnNyCQq10d+o/txirkz/bFsWp
	 rO1fqDiPRkj1HMgnjEnChoLZVQO2zhZMJelKYfm94UuS/QaSKhMGWmZoiytrs+88h0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
	b=urlCMpSvQUjfE1DA/4mzmuClcABvUm6uYra6NXm8/0kDdNP5yhhL1K1vhjHYLBD9WF9S
	 MZlBOCIakQ78fyFM1HBObCiCZMchngskxoahAAvRdrPCoMKDXfajkIUHk0llAap2Biymo
	 zPE9mHJbyl7Z4ns6iPZ+UHsSkFh5OuCGzw5TBL1U8CnDJHJdi6Ta/zutVN7E2YnQCqVqs
	 Z5VmWeYVTqW0lTOEgdRfuGbji4xy+jbE7ses9bBvfR+u9wlO0bIjNdgOLyGSYPhSj9zK8
	 cVCLvOlWq/kyIMqa1PkIRmTYLIvTYG+olkRWTlB0xXPvp10V9eiBMjeOCfYp33E/qYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgHZUbhh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE9F606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgHZUbhh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGpvO43827126
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CB5qglNqUO4
	FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=; b=f+RCsVZ6WcsBOx/EfrpudMO43JI
	R0WsC2gEaN+3Fl7OMzxpcAo8lmXV5e2WTi9HA9+FZ9j+aXhTtjTr6/JKKeMMfPn3
	nstlxu9Vz/s4MoH5WVmWbYTorWSVFMEJaAzU5mnBfHhA1sJPZoSBnvU9UfHxXDHw
	yV6ITFlAznxrKlTFmMHp6sBRCKWqIlsjDLlNpPqrZlXmSRZ38MNHV7PeyEO9rcHd
	nzkCSPRNZ376B1xztOcc/gt9dRqgUoZ0AfNAOUGDIz1ammvQmqISijUxQg96BorX
	x5RpZzExp4TZ2a7zFbtfBhTs50kJPaWET8PGa9LVG1LH8YBQ+s1R9K/9Vww==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne3cut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:14 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f79fd09dcdso60161145ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649594; x=1799254394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=bgHZUbhh7zizGUDWFK5jMm7olSuEINtodSuSnTFaNSUn4X72RS2cr7wuTwk+iZy/Ql
         /yrVXlxKEy9NcHX+Potukl0upH4sGJP9IM5C93/5lJRVtkjwB431ZF/UaCqVhOdkcDvv
         8Q4qvRuVaE5GbtCCAPW+jpxemk/t2A519mVqVHamX7lfhgZGhb7wI1n+w7R5Kr+75WUK
         4r2RZK8yA/4sUkehZAc4Sn9QeVQ9lpbyzJmRBnMcRXDS2omk/PLHQp4BpnZtNSqVS6r9
         YLoYn/ukWLN/1q+bJVxP+lqlrx+/Qmm/nxmOMSVIe0dwhSlSdH0ZPsJfRQtxWgjXCZ1L
         40tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649594; x=1799254394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=ntVYWt8WHg+Tcpei6beQCLksorLDhYYcXE8UhD9k0Q0kBR018rBqj3/AtPXkJThF/j
         JPCGaYPnPNoI2oOQaUOJYSOYV/aUombXopyUzVJQTbl3IbcskNXTl5Nq6dNhHN/iRxvL
         GUHD6MHlhEsSiUxNwiLkrdPTzIr/kBYNI0ke6gcan2MiMyPgEI0u/EiJoHF0Q4Wcr5wn
         pZSVKXJqKZtOl/ucNxAkd09jNyklj0TFRGM+0XW/Lordh/uhZy7bvZyf0trrWTq5OBjp
         4XRAqxRNPcgLjeH956coAhtMpA2oNBtRbefc2c8s4LGhulR1HwOySMl4PNTVSIPLMJ81
         sHhg==
X-Forwarded-Encrypted: i=1; AL+hErEgqLr9tBoGc+t3xFTxisZCl7ZAGSqM4XK2ZAW5AwZzTI51qT1IUeEpFgB7jDFnQBbGZUmMrpcx62zSPHXS@vger.kernel.org
X-Gm-Message-State: AB4q+uEoLI91jH0nvT0doZrtrb8QN1Iaz1pPgiTBqNIo5zA3c66qNQl9
	6eOGlG7akhwUS9rh2WBEPTU6qKuqPoiBXTX5iV21DCeasO8P8tJ13+rtN0i1/dKYO4BEK6wd0BS
	Et6pb+TfynDJy4stYA+6GgXqNPGAnEHhXgV3Jpw9WUOW+uzcwcjaqYbTpcnrK5//XFQS5
X-Gm-Gg: AZFdTZehLKpfo30CUtavM4dsuWiQcRLBKdf7Crrao/6uj/gvgnCG/S+Cs7SWMcUfdLV
	NvYUrjTrGFycpaiOmi+crSllFbzkhiXdJ4RYV9jwbz7m0YAVqgmWMCzBIbQ7PTdgp5Y7EKw6PPx
	KbQKxNOoV3mF37PWJ7yEfNh5YAKH6LsbV318zOk3sik19jIJkG0mQhGZ3ZdN17uQxbHM8vrA6Z0
	onQXxhyJnyD9bcqVmzHWPKMLOEetWyVF1/XK4uMOP18Fjrp0M/fJZbQCRDF7WdD48Ja+TVqqyqI
	wGEamOSH78H4KbQlaPwHkfEjFiLwWpHpRSYj54FVh0P7YykRUODcAXi1vQAe8vOkK0NQkRv96Vk
	4YB7O46Gq7B7PN6aSfIbqvbaJ2ZcBxxrqmUOJkk3FZgS6KZYaiQVOim4h1vv9jIB+mSKca6uxZH
	XOi3i4RhX8E8m3KVImU4I+f8DtKx7lQqHJ9M6vMMgvmRvcoHytLSupYQ/c2nNi9y5QjhNR5Y0Af
	rU=
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526207a91.34.1798649593513;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526177a91.34.1798649593019;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:12 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 5/8] arm64: dts: qcom: lemans: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:36 +0530
Message-Id: <20261230165239.3626774-6-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: 3i7fLyPKNxuYnFm9swwufTnv8UyqZ2pP
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b3536fa cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=ErG64RBXvffCc7K7nskA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXwq9gJbJXBAI+
 hAI2jGkZpmTI+0gEsepS2OWDktdKDKjxZdZ3mhzXd5uL6+u0qlE1FYczZ2UVEzC3gx0ObFe+Lvg
 V2czWgidKlS5Mh6pTv+Q5sAfTw1vV+c=
X-Proofpoint-ORIG-GUID: 3i7fLyPKNxuYnFm9swwufTnv8UyqZ2pP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXxeZJuWj++xJG
 XzgavCW2Kk/0+aYsX76hSr+4fXsKxNoKhitm4MLBAtonsLJLKgXuyZGJskctPX+GvbaQ9AGj2Xn
 rYwmPA1iu64nhHh1qBUHmWe540CXVt1RLeTnKbpqgxhqWrK2eUKkbwMjf5c9LI7qQvgRBV9Vd5b
 +ESqsPicA/dZMnAQaVFei3/ZoPrSr+f/zBojrEYrfKTa2xhYEv4BaGtIlS3yBknWQ7JttSm0l2n
 exO22RwqtmsX9XPcI7j9ZnyAYNiIScL+rAfdzermBhieFjB9GyYRtklgEqgmGPHOV/R9p4CL0l1
 6tW2sBkoobLQ4Zv7UxCLnjK0clTyT7CH7pAXfGwffeQDihyoslthuUBZxknf5bQ/2PHAPszhphV
 2f9qOnP8pGGMP3Tkab9R1sXFAKJdQNCfP2N4vezo7UXMTBqMR/CsJDQA4Qwlhsi4q8nYYdTqLwi
 oiSDBJ4CuNv0lmzhrJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The lemans SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 7d915023814f..acfa383b6d1e 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -4096,6 +4096,11 @@ intc: interrupt-controller@17a00000 {
 			redistributor-stride = <0x0 0x20000>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-sa8775p", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1

