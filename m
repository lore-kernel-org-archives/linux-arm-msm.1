Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653813;
	b=toD5swPOSctKbjWVbfGwYCzU5hyui9sJPRYww0HQOUbMdp8jr+HeE/yssw613F8x9O/6
	 7cXuId4C/4lNz/dkYd81Ev2cpW9bJfT6TwFcKfuwCTqYY1+0pyYmVMn7jl7+JukYAmn5o
	 er63Y0rH0ob6O3YILQxf10iUXBZFE2DlhvxzBJsmg6bYPNSW28tKWf5BBPzTNp1Qy4VnP
	 jE6CvEXn4C7FEtTWJeig7/exzvrJVREWwjQ06fp9PbMA9aFkgkF7OTrn9Fihb1cTMobfC
	 eINPBDKx1K4N+ssoLtHqcPwttxcu+0a/X5dZa6V3Qgw4LfDYp9HXmFnpjetKUD6TseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
	b=w2nb5OLC367EFqlV4OCogudS1wEPxyj+PJw+iM1YIo7z6bMs08q6lGVbIy+cuMWtO2pV
	 zE0RtiPOMQeJsp35Vm+3iDTKc1xnf3woWzZ/EVss0MaF7k2/uM4fYY4okU30NDOY3kAyt
	 ByNi/heh9MX31wFkdye0K/cPxOZ+v6Eik9kOG3jChpujDYoJ9RvnItK0WifYmkF8WAM0/
	 F30I53+IZcGTAHCj8oScoLNuRfyxzXGwYzxfkbhvJnzaIWnHUPvYhsFdJzzYsYeNX9id9
	 kNJaCG7EJ3U7RLDgifGDsFVWY+njEpt4G5OB0iTeBoq25yiyQIEPr0T1wzfXG8o5IsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="epM/H/l9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE9E606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=epM/H/l9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ4BhrD2387758
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=; b=epM/H/l9Q9hBbksb
	Z7ljspfq/AYrro1mAM1KB4UJdDed0/U0zmMyAbqmQEeajxq2aXddmjUURj+V6wGQ
	tsynW1ltDO7wq2HUitkQSp3KYvViC/Fs8DdYJdv/ZRnCkbES9e6kAcgB8xWRRLIQ
	Pp2Rjypl1p9JMtt1IflUwiHr53n5fjxIOSVUJG+8b4WGylkFRs2BwzrquM0ihDff
	TpoU8qWMA3VD+syYlnLytUSDY9VwTE37kRhjd5FzbI0A4DA74bThQDoA9atCs4Ar
	RTYFgED6b3GZoz0ltglT03n2NHAAr3BMJZZ3W3zhXTO8yqeBNlV1TeY5qGuGVnnJ
	oLyTfg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf80ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:51 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so479523c88.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653811; x=1798258611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=MehqipYR7ZE2SHmV7mncoI/nLLHkbR74yKKK7nT7kz+/trTJSO4BYcVdvq0Ryd3xDF
         LKA4RB18/x0mkRoipvv5UvXj9k3m+6nW7abwAO+iJmORBSIY6cCOaImeCeyA8zFztmGY
         GObEXbbmO7en/MoQsKCktv5fTnlDq2nUfwXXbwwDWpfwAqd9ZGt/AY0oYpr6Z9jGT2rC
         XZ4fH/WsbIeHMryXARtZTa6g7/LfQcwtOFq9vRP3kR2WvMflkHg2Sddfo7m4+BnefqhY
         wTIxKDei2C5Sm0zu3z6u6HFZVbxKbJsiseNxXPB0LwzUYBuVfZABVQBJTYeTSyQ4M2+P
         P9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653811; x=1798258611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=10Otf5hUZ3j1CPd6Ntme+J27ljjyht+3RHX67zKQD7bldHVpXcYGvSe6XJaZjrbK9+
         SHQa53yLqrJD9PzIeaqtHHF70QyQP9WGI/SPb1+V6zvn++tn45+3hEcCRQ/P+16K66zy
         cAu8EfVKgIUm0zyj8pUJvH+qnCK6HyMEAbMD9O4kK8R1szEY2tfhgIHP3G7PpxSv/s/0
         BzX61WEMH0bJwnU5fSUqW5Ikx9QKBijxLwRnx3po7AHrUY0W/eDJmnEd9gzpIVeOCTDW
         e3YV/CLqgcois1HSlI+0B7lmk7gf0f2tdjiDsFVJg0ET78emamY9gjhQ2jDL5TeM66Au
         tNGA==
X-Forwarded-Encrypted: i=1; AL+hErFRtYCc8/y4iw1FGwNP2pCzyPUmwNjiiBtTAntU18wu2LTX0RgyR25Xw9q5Kgx5AUuE6L1vxbz/1U756v0a@vger.kernel.org
X-Gm-Message-State: AB4q+uEsYTtUH1aGPvISAEiPVVk5yfBrbyAJJfre1YVbN6hMdOhnoyMu
	tcJ6qJaJACoHqq4hruHUHZ0hlakIkWSzGgilvEIC4BGTTNl3p0+JT7j2IbQ3ory0YpPJbBXOtjl
	ppDGnkqHhr4W1QhJFfv7Vbt3voRYKCnwN90HA7BiYscmm8XOFBDihlKKeD1oYEEBpPKYw
X-Gm-Gg: AZFdTZftrv0yCqHYwN1LNNsHTFKPKINj/sJtB3ai/Qf3e69r3/T6fsaCOGU+oZ3LT8E
	OfKhBfzzilsADw8VagRdjjd2yeOkMvm1l+9+h9/BZ6b9cjb5OmKe8HejtBk1YNkxpgSk9/1GWr3
	vdtgh6U98991JtwiwOytMj7vANLfUxMe4YNMrvh1zZcB+Zq33M8n2+ug0Aj0c1UUPPNw1F8wEXd
	TbdtZdTvLcyO7J9haxQvkhVqcrRxvVdCA31YWHcoAT8Vuw0WSp89d/GWwH3M8CcTAX9NF1K6/7/
	h1HquytxQWfSOUDQuk2ePsVM9FRNZjHFrcddCS1Ldeur9ZM4H6i+jecQMrOltUAywZ1jprmvc1a
	S+hTO8j9OXsaxCA7VGeUTZb2PIHx9j+sxbxvYRZPXZEmzCzVqqM1lWodWDRH4NqKBR+sMC4X66I
	J9635izOXSws1uU7h91dfXdKttuK6MeUX0tOw/w8KPNpxs+vLtAcNLEddIPenQZMMDKRpjsXdJa
	eviZm9q3PAKMXJCkw==
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320118c88.24.1797653811113;
        Fri, 18 Dec 2026 20:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320069c88.24.1797653810571;
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:33 +0530
Subject: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: LoGhMc09DrGWaGmLDq1IlUzCl2AmB1EC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXx5ClPrKLDV5K
 odIWrYB5wyLkX3C91pkcOWgDKy820PrC/LDPglOdukUAPoshFsqDxBv4IVtwPQzNBmMG9nBX6Lu
 liZTBYXSIxqDZHtUOOuG0k+gi/rC8+M=
X-Proofpoint-GUID: LoGhMc09DrGWaGmLDq1IlUzCl2AmB1EC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX+HWYtjHJs0ut
 YLDIThGE4ndp8FwHst6RvPOTdxfwh2r/VD9yrMkcBdeDm/IHSZjXfwM1r+BicMqRvnRaMyVb6QC
 FI80iI6quRuKY4NaKPDOqiq+gL8eem5UvHrVtexnrWPt51wdGljYpdsq0RNe0oovh0pPFuQ12oX
 rrsMvW0DAG3Sh6bornjH730V+ADugVZKjT2c2UTcYsTgc/MZr5V8K3UVvZqxGpzF7t+nmxsgVoa
 FQ9RqGuy/oTOu1zjpLmL1Eerj0NE1Yx5ALLeR5unYrLF0bDe9OBZT8Muf7AtHJ9dL9wRA+3SxGd
 PCmOx2fG1tQ4d9w2AUPqhitqfd2sJ2TlcdMjkwANV4em/PKkXBjSkUKGsOSm80HXrkEerSieE4c
 hKsR74Vdn+FEtGpWQCeqiXGX7p+iCSN2UQtG/jBp9Q9P0SAdnBLwGgTj1Z1zbrf82GY5Ic10DTq
 xOZTOQVt7BquqdRwRvA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b260533 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

