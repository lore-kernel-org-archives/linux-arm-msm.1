Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649611;
	b=SWSSUiuJfrjAtDj7R3i/aazZjarDXA7Cu8yeqNCqbmYkDV03Fcf5zFs3NBkCK1j8+8Mg
	 7rDgo6baQfupT/w0JqAxbz2KcNNNtnS6KElU57rfbptYAc/SJF2ubQu4O5hTKYpdbccNF
	 /Xtigg0GRkN6sJfM4oBD01UVjzu/Kmt3p5+qrbHUXow3F6jPPCCGTLcUWXH8ZVgO5o+pG
	 eCJahfKSepF7fegP+Df0I9cNnfZZaijk/wNE/7Owqv0NxPAqAAaakfJT6+lklPjGm/pOE
	 eL1+hmN+XMjBSOXEQp4W3/Kfrwm0ZDWmK4p3w0legqKHiVwe9AZlYumDLEmcAzcofDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
	b=Jbn7Xh547f3m9YOUOwdsm2JGx9IbgTF0snCNyQewl7Zv5CFB+VcSoULlA0qBnPuvDpWc
	 K8rXRfa7Kpf4Tu3auxDAm5osYKq00M2FiUjmsN2V5CdL3BaiKuFc2Oqd3h4qqaZsnCiT7
	 UCDO0SlZoV2wMLu6k8Lf3BcrhsplAAD/Znn8ZvAryWCu6VpeZloGrdp9GIjXzSmxNEDiT
	 CoRRecXqQoP9//wakD4fnk9SArg8Iy+byh32DYB9jcdVrmX0X8E+QQJQBcXjcsEpUJuQa
	 OspLsg68875lmxRzVMNwE9oB4pgnHK6bcBo4kKS65D7M33ms8N43nLP/YX1IAk2G0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dXh/DhYK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faGkm2fA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E1B606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E1B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXh/DhYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faGkm2fA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGq6vG2554753
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wixJSAWsXpL
	3oGxi58/JaHDZkddykJmwGF8xAROVGM8=; b=dXh/DhYKH0fUER7Pjv96kMF6KEG
	e4ZUJdBMuSlQr+gpbm+J32uDUMk0AlxY61hFhsx3L8JcRYziV8FT71328qwZZOgx
	KEuTSHvVwOSAl1Q5ulP5rO0Y0u+ybi0BCaWZnaM4s5mVfcGJG+S9O6A/6asohT6N
	8yN7h52VVTW1mOLuBvlLavJTwQ0VQLb2rhazHN8WALmqIDRtvM7Iua0mKPjLA/r7
	VXcma9Y7LWMxsbj1qPCsmBzDyWKD/oFrB14h8EsNUHuYFUB3XXc2kP1OSubFMSw2
	1OcJo4JZaXntL7pjwxt/ZkScDF+2tsFMg4iXcngcWAlGxusDHCk76syr+7A==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8bed7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:30 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso5839844b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649609; x=1799254409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=faGkm2fA0T/e83khI0KMzYWnCkG1ghgISfyW97ZvuiazE1npd0QkFq2G45mvftP1/k
         YD9gQaAy+xnF9+7X2nwl8CsLIRqe5pGAUs0wIbiF8eZDMhNW3FqwBbAcNX4tyABOFg55
         mpHnmaRDtFqRy3eWhSmROLZ3m8cdsOOIPtrVaQ3IwDUP6njpDMNC7Ck8D1GWLPGOBAOs
         z2K1hH+2dCPezNulvHsZu55H3k/oE+wFnWu3ShZ8rMoLMA6NVvGnsRM+4McsBVMjXVvS
         y+lEJVtgputzp/qypVRZlOVKUtrdmQzG0+8tA47Kf2XmF15LDNQnClVk3S2k4Lj1tSRR
         U62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649609; x=1799254409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=03wBgwca5Qt1VH8TKC+gGbQlEbPPgpWZ65LcaFCHWswKIyOtkGGuOb3sbmBzZAdhse
         fffq+1BHnMtb8Rb5C4LuPGCqEjA1I5W3xz0tRxQavCpkDHO02RGUUDbbGXe3NkOyVNw/
         ktM5kAWW5Ftuf35SF63+vgiYKCr0KtPtNu+nVdiCAReC1UXWSBcfrE9vtugGpfK2bGql
         0UUltvh0FmCkyjD6JTIek1HSIIGIfsSdou/RghJgGPeBFhFvb8teA20qgdFb807/KLJD
         E+2fflY/73h393feKZTeHVKLwfWp7Jo9KJnpjNf1V9LaCmElblGHraQeLYiM11yWqwJ3
         M/Fg==
X-Forwarded-Encrypted: i=1; AL+hErGlu8RNZDrYFxnBwVi2rHUxp9mIkvf99Mw+MF40R2VFFqht7h16vtLWAsGkgnrFwENRs0QJAkRmaeh1EoAr@vger.kernel.org
X-Gm-Message-State: AB4q+uHRvj11f7pwKavGK8tRhaC9T9M/gBRyDxYQvKvWN9oPDLm9w4IU
	vWRph60NMNzXhqIpTvtXBgxMtqAM30dPviwcBoAXrcnQnw+Kz23vrwwLlMgdzJozDPO/M/PyGtR
	M3T5x0JFWdRlFXqCXeoVeJQw1IqaT1aS/+tdJO3RviluPF8dosnWlRHbFdXA9xfAg7+dO
X-Gm-Gg: AZFdTZcji2UMsXkvXQNRcQ6VDMhl7UpFm6ame3WF5T2UKocjQJBs0Vn/KFW5MhGOq/M
	42H2+aGNry+C31rHwKzmCzf1X7O0nqQKFE2n+1XhouChce23c8T2EmQ9bIjcxI13o8BOhrE7zH+
	tSiprN3VYMGkKpuSlF88BAN/Ae377N5v2juB8QaF62cM+G7CkOwQEbu/HXPMF5bb2t9KB+vYHyB
	6vlVqh1J3D1OawOnQiofSfYxFtHxMtvajaxHpP+P0elGFs7NtX4hn60WchuNgsfI+vF8xMV82M8
	7s1U59a1HU/AUaWSBx6aQWsslyGL4UAyfVMgLiVx7GIdvB9/D6TYIZZ5BUr+hUYP61PcuwgR46s
	XFfPgarnT/2pbOIoHClLprctQPCvxKBzS5PljDH/P25/LbOuMl2LjmtT30smRQRo+LzYpkKU5lm
	1YTJAx93iyRWEp//u/jWnDPT4TrIkPfIO2Ahy4xjUuAUP4O2wbKSM38SY6y56TwJEX8shYKYJpu
	8w=
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239448255ad.4.1798649609350;
        Wed, 30 Dec 2026 08:53:29 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239447985ad.4.1798649608866;
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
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
Subject: [PATCH 8/8] arm64: dts: qcom: monaco: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:39 +0530
Message-Id: <20261230165239.3626774-9-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX0gAS2P+mIs6k
 5zoN3Ud9SnWIYwNKk5XnWsdN2nc31YCYuIKfJGKj6+xKB3sc06i6Y36PbGWrF2AnKmi9EOfLzgI
 tu0VPxfo4YjcYK4CXfc5ZPnEfJjSoku4izArUe3lS6VQNSccxUQDXjLkZv7rAvYl5OHnlGjWWDP
 Q1ivP8B0Z3eAENFh04USBCokzEUNzne0Igw5r0JelLIa6xkb9rTi1ts9JUn8Z1XCf/xBFGvQDgW
 oo6JU4zUa4hj5Y1xTv9StKxXmymNqSQSnZQmu545V3VIGGDmS9Zp+9zwf6RMGrjs4Hl6wJBhkXk
 GJY8JnCnOVOdUhHQAdZLpfzGo3jFWuAYFpzf71COQDHkMSetz7l5f6xjgVOaBZhDpStltLwvbFe
 WoIWCxMkW3OGfE0ZntV2PHRUtqkH1+5mUHFsanAJ801xP6EdlvsnGSy2FLPWdE2jeLosMx4Rhdw
 6bxqpuoBe6171BXgKIg==
X-Proofpoint-ORIG-GUID: 7hl4Hlw64w9N06nCQv7dWmEfeJme1Zn2
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b35370a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=QiB73tGq6AciPErsXrEA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: 7hl4Hlw64w9N06nCQv7dWmEfeJme1Zn2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6tgrhVkflq6a
 b8uSsCzBOaz55kMyCDeN6X0WbFE0RF0X8B2ieKYrxLSd+zIMqBaMK6jSJn9QjHwn3rrKH3MAk7E
 RDy1BFHs0FUs5JBi6bMFokRJTkyrTZQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The monaco SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a5423d1be517..7463ac7f29b8 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -7507,6 +7507,11 @@ intc: interrupt-controller@17a00000 {
 			#address-cells = <0>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,qcs8300-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-qcs8300", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1

