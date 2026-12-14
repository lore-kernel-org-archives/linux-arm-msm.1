Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260262;
	b=Tafs5CXHtu4jr/0IEK1NUftjMvoCKgviCphuBvXrorRfgMoJKVHeeVm7ZJfpdsfkYJV4
	 oHCEvWLkBgQ2uvKPwz5EDaRGCvB67uJaOdqVFycA7xNVDXddpMhw0TYEHferPigoqPfdJ
	 Qy4RBXExIIiaAbk9b/PO1IJLZ4o69fvriKr64ARKUAfJw+zHzw8CvyYqY8AY5YPbXyrNG
	 E6hh7a7+K2ycEIesyuE9ZpMCXHxKK/I5KisDJ7nCkQIeRlghqg1kXsRah2C5DPtxphqVl
	 ks31YYCtxiSg5auvNEY3pZSA/Qbz/5u9KSlAUd7CRQ5n/54p0QiCHfKmA8xSedHpcRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
	b=W8Lci0Loiik21Y41gKOxInnABxRL6UGy+T1OGJObtRV3Xxy4ZO7OLMi3ip0l4A+1sRgu
	 JP/XFlh+sYqOQOkzlMbGxrqNsfrfG8Rem8tBDOp3OZRlgHItbQ7spWX9YnQlfzhXNCzPK
	 480ChnxW1y1kLJIexCR7VpUptdJrAhecjmHUt1eSKvObsmCMD0oMrEyZWe52EyTfR+khg
	 KREA2Tm54+SP5y2bjC6WdlRBnrEdbzplEd/3xhYlo3AhE0wc+ko6sBVHUaulXm7JvRawu
	 cDkwigLTYiH6UgNabN2vQ52VdHGZuYZXnSTpqwnEJxaBWoeXjZxj07w8rvimLTI6HkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QIPUVNI6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fg3oOLum;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C11606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QIPUVNI6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fg3oOLum
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkBPV1530908
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:57:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=; b=QIPUVNI61C8nEmqi
	J6DmdKP1P7SFednA7p2Wt/r1gDMvUvVH/AdNbJKwPYwibsoUvUdIV83swMJC/3qu
	M4GpLlj2VlE13W945ibKQbrwIBJ+2lCy4lBUGGYxxKVHc7aD+s9R1HIP7KCQut5r
	P2zeIKny089A1Vbb5S0GTz8o1yeVjPAbCXnHqM/GnM9GbwnBDqRae9w5O3/Yi7JR
	UWXz+uTbK/Q+qJRA5bm2ROpvrO276Y4W0Q3W4cDyN9X9rsguNS+V8L12hSH3+VU7
	uGOZqIL8gP3y3wMgB1WVm7+kuAD6BL+uMABXBA6Ac51U840P2g7DLMLD2bp0NfmZ
	YgniPQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8tp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:57:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1610702a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260260; x=1797865060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=fg3oOLumz+ybvx+jy6QELYrBs1AMf6UcDGCEYCPNpMH9ryPuHscYYUEYynS6KIPaMz
         96dKyMREFyoiK3yF+KZcJn4QBl8DFYBVGSI+5REHHiZxUkTu/mlkAqWR+p5XoqKAcjR/
         oXVcuiwrkVSMkT+q42ctPqslBYFaJQAuXLHxlJI0rzXorf8ETHaZ2hkRItx4uKeb6O4G
         6AiNYHI3xcD5f/NDpw7LvMgTihauGxlYB6Fol7SRSXCmJs8ADS3kwn07Gm6/8xoK0miw
         ekv2u54t+8hjjC8rNHlS7TnJLLs1wxaT1CqEW6K7dj75A/US4p98JKpTdbC/unCj5Uio
         YOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260260; x=1797865060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9XzHS3s35YW3R4w84PlLEUy4Dd3kchl/YOkfGPOWTM=;
        b=Az3Ta8GpQCrW3UxHI4EW24X0BgpFPTLHuc8ny/COMYNOzoNv2crGtWgwrFQX6jL1U5
         L8llnocYB3zDZLvPtyHXsGQdqg34dGUgI3L61wMFWlFnB9ych17uRES4+Kc4NACoEOAb
         pez2YEoQg7ig/vqUQJJsPkaSgigueBzjBs9R8NVyW6cSnvw8/TU+eGmPQiYl/HlfH/c+
         gjfSoJP8YapVh2/BgZu3sbNLuuDYy0SkixqgEqVdvIiwuUNGW/HLn3UMt0Yc/FjsZ9wE
         KJv+GymfBVzZfhNIYErI9jLz4zRVSLNpklfLzNtVJS7BbYr6L/ckxnmrHTxaCxAVH/MW
         hCAg==
X-Forwarded-Encrypted: i=1; AL+hErEZDI8HcvytJ7DXB7ECDyVXaoyLYjezcgW4rW9/pSdgShJW1mSbphr3vtQuyo0XtmrwutpVDhzLg/w8WYHA@vger.kernel.org
X-Gm-Message-State: AB4q+uEVGyuu/xAI+iPrqSoxnN6hta06c7OhVnCRVmyB7JzcqiXDktO9
	jEx37LxywHcRZHMjMRB9P+1fFzr8HwEElv0HNZ9qEGlB3zA0IUPp5GdEQ+35K8swtGKEwwoZvxj
	B18Tk0obQZ4m7kyraSd/RT3Rj7FHXY9kbvFkJx+nf6Q7snMfe3LGVjoHCdXXzXjG299Q9
X-Gm-Gg: AZFdTZd++UbEmMfYNfseBE153Hw00ahMSdvuyc7/HpjW1s6eDApviupVd/MR8eiY348
	mZ84E4cWO2IYnIbiR3XE5ZXn/+kocWOglIFgVru5biZwP6fvlXqYIfmqwgsCVL7vMaGe/UoA34b
	jp951lEnLgcn7f0FzNvfYv80oekHaj9rigKag3I+EynlzE+4coh6t8bDI+lxYDHLvpN/veHDLGp
	qc/oEHKL2yJ2MYPP0acm9ZKAnSEQAEnygK3T9KnlqBCOSOlViOnsQ0+P1lwF1StBqbN/bCBBzpu
	wJk/rLnCqBgT1uLm8OlrMlnSMAGrnHnFQ2M7Xx3ViHqbUCtP11akK4+u8Pc9GNlcEclLGhEwbeL
	by/K1yRvYP6v2voKGcRMsrW6EtZEIRH9dfV/9xQU+wdSRsv5ZAyVOC15up9auERponc5fsM7n2H
	e6F3ih/XPg03I4wvLzhVEeC3yFbKxNFiqB
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685891a91.32.1797260260113;
        Mon, 14 Dec 2026 06:57:40 -0800 (PST)
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr4685855a91.32.1797260259527;
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:57:39 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:29 +0800
Subject: [PATCH v6 1/6] dt-bindings: arm: Add MPAM MSC binding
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-1-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260232; l=3721;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=b83QZ87lvDW7cVqZFQ78BzpHRgeIAf3mNUnBNSqgzMY=;
 b=LCXQcIJT92QGtwN7uDBMhIJaMHTqi2OhziuHld3nId6p0MrIUaDzLDcwfJvShk0Etc4a+YJXp
 RHXKNenT8DXBiS0sAa5VgQFBkKfbahvTtDLl4pea/PjFyAdI5C+a3i6
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXye+RmovbcRBa
 w3cmMtE2PViHSBfdq8h/UrQHdLVGaeCvqWLh9CxrGpK72dX9SFOqt+L/U4LCJu+ffHiu+US86S4
 l9mSDgmq4HK05MNhSLxDJN8tLc+0Vn/JzH7VIq0WzC0c7wlUZApbI1dcm/Cakh7myCohl7F4Ksf
 vVUBNAQfiksLP/A2IoWjAHqp+wzUqvKm9T24s2PvWvu8pFMiTKlD3VyVrgjPtq9x9IMxoSAaVjX
 mPjsRAYM3vmMtT6ycFOSufT9i1S1V8C3gnisjE4cebL9d+mD+T7Oo+z8xpRA+fZEhTgzTm7zjsJ
 IolcyawZxoWt4Zv0gRy1zV8ldftW3uGCsxFuWSlYt+uLaMwJIJaDKAmRgE9dVCPQ0rkklaX0jN5
 6blheSgK7XwIIIoKGbyDEuL8dCQXAzk8NOXa7/flAEF8MDc5XTyXwgAxZd8lgXNQxK70w2WltUm
 /y6QbhOw7RhQkmSrCSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX9rxXtBsmoULa
 PiL7rOKb0mKGChN1aHAMHdHDxQltdYiMnQ6L5xkJHTybEzqFaZFPE8XUaYvZvTaKcPJec6fSEl/
 6d2vdVKAhSqUuU12SPCtNfysz6H+bAY=
X-Proofpoint-ORIG-GUID: PNtw61rXWi4CV4AnrBRzSUYz4XcZgf5r
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2003e5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=UiIo4169r_Lw2UoxLg4A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: PNtw61rXWi4CV4AnrBRzSUYz4XcZgf5r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

From: Rob Herring <robh@kernel.org>

The binding is designed around the assumption that an MSC will usually
be a sub-block of something else such as a memory controller or cache
controller. A memory-controller MSC may also stand on its own as a
top-level node, without being nested under a dedicated controller
node.

A key part of MPAM is we need to know about all of the MSCs in the system
before it can be enabled. This drives the need for the genericish
'arm,mpam-msc' compatible. Though we can't assume an MSC is accessible
until a h/w specific driver potentially enables the h/w.

This binding covers only the properties currently used in practice; it
can be extended as additional features are needed.

Cc: James Morse <james.morse@arm.com>
Signed-off-by: Rob Herring <robh@kernel.org>
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li and Huang Yiwei: use oneOf for the compatible to allow both
  standalone arm,mpam-msc and the two-item combination; fix schema
  field order and yamllint spacing; reduce to minimal binding covering
  only properties in current use, dropping RIS child nodes, the
  explicit arm,mpam-device phandle form, cpus and interrupt-names;
  replace the memory-controller example with a new top-level one,
  showing the MSC as a direct child of the root node ]
Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/arm,mpam-msc.yaml      | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
new file mode 100644
index 000000000000..c703cb87c3f4
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/arm,mpam-msc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Arm Memory System Resource Partitioning and Monitoring (MPAM)
+
+maintainers:
+  - Rob Herring <robh@kernel.org>
+
+description: |
+  The Arm MPAM specification can be found here:
+
+  https://developer.arm.com/documentation/ddi0598/latest
+
+properties:
+  compatible:
+    oneOf:
+      - const: arm,mpam-msc                   # Further details are discoverable
+      - items:
+          - const: arm,mpam-memory-controller-msc
+          - const: arm,mpam-msc
+
+  reg:
+    maxItems: 1
+    description: A memory region containing registers as defined in the MPAM
+      specification.
+
+  arm,not-ready-us:
+    description: The maximum time in microseconds for monitoring data to be
+      accurate after a settings change. For more information, see the
+      Not-Ready (NRDY) bit description in the MPAM specification.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    cache-controller@30000000 {
+        compatible = "foo,a-l3-cache", "cache";
+        reg = <0x30000000 0x2000>;
+        ranges = <0x0 0x30000000 0x2000>;
+        cache-level = <3>;
+        cache-unified;
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        msc@0 {
+            compatible = "arm,mpam-msc";
+            reg = <0x0 0x2000>;
+            arm,not-ready-us = <1>;
+            /* CPU affinity implied by parent cache node  */
+        };
+    };
+
+    msc@40000000 {
+        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
+        reg = <0x40000000 0x1000>;
+        arm,not-ready-us = <10>;
+    };
+
+...

-- 
2.34.1

