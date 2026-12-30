Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649575;
	b=MRXYmw2eaFR+MmjQYEVXIzsdvzGyKES+BwMDhFiIkvAiZc/AvslI9NvNSqOrpJJTtCIs
	 afIJXsfvxT/mEACmQiNdEzJHHG0LmkzslkQhXTFvb48lSxx2Git3s39bTE9Vy0VuMF4jo
	 GirBNfXLvCUReWuqMy5k0ZUJ25Il/D4neyQpm0Sj1HdMwfe+Jkaj4t2tPra6wYFFaB1su
	 8CSGM0X8x4mwDQsdcP46xl7zd0ub+NnQlA+wgsmfVTKT3hxUGm9/xPzQQFl/OFfOKLtl2
	 +17E/16tnfOpYso07JKCH00fYYbAIT6asd5N40i8KJ1GjF3tN1uHEIuyuRryye1AQ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
	b=tQlHWck4ifuG43xSk+artnp3SvH8XJHVT66UQDN89Xgd3bE8022bnEotHrVSWXbfNUlO
	 kY4y8cBPddleTwsHSvIWxIN9eDOfaow8XtXdMHC7jobRDs00+rw5iKh0meEBYWWH7ZKE7
	 xafGqrpDzPuVQCsHf51j51m0k81aIcDUG2kL2JzvKn9PH3XQnyCs3+AjfiVSfarSRoKTG
	 MI2BhNFWlg7Q3/uMr2faTpnRJVcpfEbvt3hgN2wK+i5glil+7/gbEXM6KhpE7GpD7vvJz
	 UkEezlkQo+pW8LNGqSMDw6PK/yb3fuX7c7iz7BnOHwVoxE4Elnw66ExCKzPv8zCoLCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEbgGs+j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BA8606A68F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BA8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TOQkA3pH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EEbgGs+j
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqAhA3894711
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rKhuZUmhKPQ
	BA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=; b=TOQkA3pHPibfEYdWF9wC2j1d3H5
	eA3cyKTT655tgbcLQFfK7BszrINDSiN3RvTdHVqSaN6DzIKhBVD1SKrLxavkmZHA
	KMbYawkp2HiEDWfZGaYqKPBzXnQwNlUXmGTbHoi6/3FL78LSO5vM9RUwu0c9JknX
	JQnbcTtV0fcn0DyvrUeVOu3dvu3iPBSW299yrxLTGm3u1b9Yl2Mlyz+HyRXdybpg
	3zeEtSyhBRCI+MLCBVNWZlACH9LkAStWI+DRqx+Irq/1ABSbW1Yfxa9y5mMc/qm2
	/LDt0bFHa4d645gQ5jljIWPys5AIbT0EVyOKGmwsm/4O8eBSuBY4P/7I79A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1rcwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so65255025ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649572; x=1799254372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=EEbgGs+j8ymQvF4srqFJnVFioGyJOHRcpPQuny2kC7WoKrIi29S5fEJzcCtw54Dlj4
         H/hvHpmkUs39PPK95m+gpeSHylDHw50XlasJBWYhctVA03nD+dC+Zb7bgmr1MqEGHDem
         ICt5xoY9K3nwcFQKboYrKkuhm2uAkWRqEO58AOKeLEX0MGmVodsaeD+Kz94unocsyxJu
         dnQX7Mz8XpD0fEpiLRrsbsoJVbs+Vx7ylJf7ZAIljTiGtSXAxmaz4K7nFaIGWWky5NN6
         XgOcr8AJtL0izYjYw18ftqd76gI6/5NBzpBdQLaODILP37fHb29+9UMyMeX7w69i/NPP
         A6jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649572; x=1799254372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKhuZUmhKPQBA3dJHq9P+nJ6R8xEj5MoH3BO1kcSw2M=;
        b=x61Kf0rSkcIBSGh0jDAJ7RqDYIuTD/SehDoBBokTNQ2UfqSiGS9Ng2iN2YeTTUeDHL
         wH8wVtEJ+Ykz3kOndKQBenKNhpAe+RZvs1PKP4dPFzdfvbuX9s+b3fIgo5EuF4Mgf3hl
         +hr1+BibZ4m0aKRDjNV4seKWrC17Kcl2xfRdRHtqQ91FrtVoWXmjiupGou6SKShQaENA
         IuiNsvsG526q1qjdVKbn6DfemvQaX+nPtUJBox/Voi0thFQTcFBtg2CL1L5rYWcZdT3c
         6uyEQ9EMUOc7ZMGDPqQG0U139vJin2r6SoCVpsX/iQ0ut2WzdmJZ20P7bGaiB4wPABV8
         ScPA==
X-Forwarded-Encrypted: i=1; AL+hErG7H24ULOXavjwTeA8mUsoDn9jqSxn8kFuuoP5q/QtFznVPS19WEbX0QIJpHwBGG6mrCRuLm95tqRdVtZOe@vger.kernel.org
X-Gm-Message-State: AB4q+uFBzpcaDXNuiANZGX7lwfp7unqXRZf+AlUnBmRMu8b4lOMKDcGE
	fPt5C+s7xCR0veu2fAh3qfnXYBfE/UMxxrGbdvtYO3BpZPQ1hyS76LdeeH9H73fl1AFUzdj+oZe
	E51bLRL3CHK0GF1Gx1r8fQ27HjAQcJGjpiJbqQ/ILVAHM12N6018oGnXrGsMkp+NUkZLv
X-Gm-Gg: AZFdTZcqTVmFyzKScxCiwRTGE2uXYP69kBIRDulaHf5UpHwjqheZIKRT3Q4mwdOOswy
	qnr8PB+lL3jgUy/C6iJmOXU0i8Uo5UIGz2aseyq+4wNTZl77lBuUei1AmOdOgkMQrsnnM2lDWJO
	zmz1ToeuS0StX1A1J41xZ5Wsbxx4Hst+cvRk1dGTmdxr0mGsYYT9BcrhvDNzorAKRK4+o94s+0q
	3asZbn+/nYD3hBTIpy5PYPNuGrTbfy3oWNaIhavM1l0TVUSt6OZi9KXvDe2On7qzVZ9BbaZd57i
	lrnzhJNLDBlEITB/woflEVZHyngYyoVAr/B8OQSq0AZHPcw7WJd/6vrYstNJhougLXqJY624c8c
	tJiASOs5qDbxZPrLIkkwLCxE7GTz9VhRNJYf51LyTCXorxkXb66j2xVqHcRFwo6+OzW47GnxhIH
	yUjIZVzqZovxP4NaM9Z5Kjs++gN1HjA70MeTXtFLMpJawZHySAZ3vz4Co7H5zTgJ54Zuz/fugc0
	Oo=
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193944995ad.37.1798649572423;
        Wed, 30 Dec 2026 08:52:52 -0800 (PST)
X-Received: by 2002:a17:903:2f8d:b0:2f7:3c82:7510 with SMTP id d9443c01a7336-2f772395c9cmr193944745ad.37.1798649571925;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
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
Subject: [PATCH 1/8] dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
Date: Wed, 30 Dec 2026 22:22:32 +0530
Message-Id: <20261230165239.3626774-2-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: eU6BTOSxSLfdV3kWW3CPUln0UoZ3u-GG
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b3536e5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=BXX-Tzz-VvpSXZCyi5EA:9 a=1OuFwYUASf3TG4hYMiVC:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6ECMt8eihvDw
 ez0vckaNDPjFiZaFK27En8UUBZzAwRoVWJzRStLvSBjOy3n65PF1BQx9fVMmyQ8ermSHN9fPLHT
 ZFkLw3Oa9Mt8LxH8nLM7xPj78U8wwla/vmU2QwdRKpe/wxUCubzOjrBubxGGc9/oD/Lr+M+3/+G
 5lnuca/Ootw/rSqyhZhgaViTdUEqfu/a+rgaH7mMJ2pycnJDpT3PkqS4AaE/HCLmCst9MRZCIY5
 E8pWO/2nJRJ7+uaEnJ6Tm4nUC4VVvHJBAyWkCxo3y1BytQcQK5AMq6z4J/E7hSlnoRc/zdu9a0I
 D5TE099XfabnqHJMzGUr331oOTTPEBzzFAd6RVKSnfbKU2o9tS27aJFJNcbXHLVP6bvJhYjeTSN
 LpYpBqMNjQYM2yu/0PCS9h6zNUyvbe56kdcVCiN+CHvL3miXLuX3RLHG5k+ZnxpvSyOV2mcBaTm
 BJlyPD/VWnQyLv0xenA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX+RqUuWy66Cbl
 hObpai9XmZLNka4FbGszyqYYynTh3AmpwTI2C9eyGF9O5bIxxuUVVLZvXxvddmWK4wvEPU3Ms0w
 Oxe6rgybC7T2N2WAXDtxWs/sOQfwDiY=
X-Proofpoint-ORIG-GUID: eU6BTOSxSLfdV3kWW3CPUln0UoZ3u-GG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

Add a binding for the Qualcomm APSS Shared Memory Interrupt
Notification Unit, a SoC-level hardware block providing
interrupt notification registers for communication between
the application processor and other subsystems.

The unit provides doorbell notification mechanisms through
the APSS HM CSR register interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

diff --git a/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
new file mode 100644
index 000000000000..0b3bc48cb217
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml
@@ -0,0 +1,38 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/qcom,apsshm-shared-intu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm APSS Shared Memory Interrupt Notification Unit registers
+
+maintainers:
+  - Ram Sargar <ram.sargar@oss.qualcomm.com>
+
+description:
+  A block of SoC-level APSS HM CSR registers used to trigger doorbells that
+  notify special event notifications to one or more subsystems within SOC.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qcom,sa8775p-apsshm-shared-intu
+          - qcom,qcs8300-apsshm-shared-intu
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    apsshm_shared_intu: syscon@17c00000 {
+        compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+        reg = <0x17c00000 0x38>;
+    };
-- 
2.34.1

