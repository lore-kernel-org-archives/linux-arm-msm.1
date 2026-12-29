Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566282;
	b=3NyMd/OWBLm3XsF0VOnhwTTuSxD5fOOKlpFQHnRmOmoRLDdE3ThS6Wu9TdNx0EdX9VT7
	 g/dEEPFisfIRfHvtncnGLlRkJJTt/MKfzIAkDwinxaVA9OVtrTE97UgDkE3BvRkjRbGSb
	 RwKn4Mw1dtdjOkAwGqJvGxw6uSK6YN1n8RWkcnXsyoVsmbu8fR+QoODPi05xy2gWdDCmO
	 CMhMJGRodfLFW/1FxiTyCazZ1GutlF4qd2Csqa714RsbIgJzKl38FHJE/aVDUdfeis8V6
	 +MkR+tQZmzuqtoxoRWc9cToXAVDNJgJIc1AZlu/2S/JKkfEdDiHK4NV6etkWbifGANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mSPc1mIWDchEsz0Ua3xrhSxxuDiXlsPkEq7bsBua6v0=;
	b=FdEW4IWtRbZ059KqUwIhziv8B1Ar1JEeNLHRA2To2czEsMb5o5XZgjlzVDFcIlISfFGV
	 FDScVfql6/cE1dDC6g53sZDUlaFV0hs676LJ8Rx8cvDVv8AbO2l26vkSe4S6/PAQXLI2t
	 3AR0T4OLpi3Cukh6erutq/2gaYdMAz2HU9aPRcSEHgjgU7SM3jAairZfSfIDV3qElQSpS
	 SIusLx14fOqr3mNc6e9M/l/KXzAmqN3lpn4qzq1a5zpJxReXbdc0lftxx82/t7rcX/FZJ
	 NazdK1/tgv/XWXNFe3D8afw5CLHniCzO7gUZ/9SyoAgmx1Jad8iq+CPHACM8Y4+TAjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ApYIn1L2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA7gdM9H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99124606A68A
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99124606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ApYIn1L2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA7gdM9H
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBQqM2135698
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSPc1mIWDchEsz0Ua3xrhSxxuDiXlsPkEq7bsBua6v0=; b=ApYIn1L2D/dCuSpT
	dkZLKDQ13Zrlvp+FPfmuqJlmtjSq3Mycie+uYS41Vb3PmyZa8ZifouCMUsnc11YE
	Fr3adu6MbSO6MfufAvm5+PO+seqeQgwYGG4d+P5LNO/84aH8UEL/IpdEFqbrGktg
	B31od9t0QM57pVH6JUv1+1RcKzrFSUnP0JhiR/Kh+mujS0AfBhAIdmzQ0eEGzMoS
	gx30zCxOUCh0OPRS7HrlbscefSBA9S6VPvRWKIc4s+YfdQe2nM08yGZve434xMr1
	tQmX1spaJYXB2MzJXoHsuOoqPt3zOigvQpBf/gLsbN0INb4I/5rmYok2Jx95Rjjl
	Ht/Kxw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstunej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9541f7a9888so857575185a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566280; x=1799171080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSPc1mIWDchEsz0Ua3xrhSxxuDiXlsPkEq7bsBua6v0=;
        b=XA7gdM9HVlfzxVcQe14UntDRZNm1MMeJJNyyU5Dx1RT9uLlxSAHP8bIa1UVx/4HWn3
         YJfE0FUdNQVHUjypQLbBgsmp8DySyw8EkKdrT28r1KxVAqGEwmK5zwb/K4g7jQvJwObm
         uguH5ZJrVIwBJM2Gb7xSlCYvMKyOmx+IDOxj71ij1+SMNiGs89QUy+5JWwwoVyCWifES
         Jyx7MHHUAJGEE6b1dWcx2780JfKWIGZfOe+6KOVeJr5TeIQMYrx7GWjzrYgJmgwZpB0B
         co6eaB8slVauQlRhFbRrGskdFvWfUFEllq/8M4L+7wM80H+brrS4QeVQ2ZPVot+dPOCw
         38Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566280; x=1799171080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSPc1mIWDchEsz0Ua3xrhSxxuDiXlsPkEq7bsBua6v0=;
        b=zCXNaLXo7tCAtmg5xApANfg72qlgnIFhDu86vd7Y6eCza1boLUdavpSXwGaU5LphFI
         Z2S8BEFuVz9FcumIJa8gUtPr4phBarTgz3NroZ9urNtm0JOmk6T9/Kc9LhwAwoc0VuA0
         kWqYNhOjfXbMTZwQthDOMYbqwwwsXuHP2ILF+0YFOaghGLZkymodi9CD+JxxqiemleAt
         bKtxSuCMlJJ/9dQYBBCYjZRlbmLChu+POlTU95MA02oHqT0TMU+mCaCvsVuHPUbSSmNm
         +8TobaQwOgzW/YPrA2TnNXHzFmA8B6k+/U48qTMmi5X4sXWiQ/edFGClBtAY5Iy9XbgR
         2l0g==
X-Gm-Message-State: AB4q+uHDBnrWOCa8vcKdPBis32mFUgU7tW9L42rVNmDOmNItn+0pVosP
	BYT2zY8H4Msd1vxhZ1VKjblkXhumKPDWNTapBQj+4a8Cz7flS1tDrLEoqL2DeXZNlh1aDBvaTtk
	HHaOwTd7kwD4BnF7f0hgiJc09IiNaMoJZL+Q/9yD5YRD0QmEi+mYpcYO98fL5oVIKx210
X-Gm-Gg: AZFdTZeIOv8EFpCThg5pP4pPPiUFRxFT4HVrwvQ4jKelw02IZSO1FVz3fq+mR0doLFG
	CZeXY/Ke0qTSwKvqzLre5Z/031tz2SdEif4leBydDvynsDo9JUTPmLqcFyG04F9KU667OCtw66w
	PPzvtYuRV6aUYfx6yvx9m4f4NPtv0q6Qo3EFrKPKN+92NaE4qPbi0UcZuvVfTMx7LYwqEYb7Mn3
	C34S7TWkXSVIrkZAMPMBV6ot09hZEOsVKSPgy134XpVicYPNzoNEuXDRXqewF2Ta0ZNV4uKyV/L
	gYnNXfVp/gKJ96RJm44JjGgEuORxFoknm4DoGEeOmUCxXXsVKfA+H2AY88iAyQO8BhEZ5JpR3o+
	AeDOyoP2In5Zy5mXKdFd5Kn1Bjy3Krkfx03DIStL4e5Tdw7WXchjDOA14JfkX2j/I8j/tR/OofJ
	l0HegwQzjtAi1gDtqkvhwAoFt5Bw+2LjL6Eh6Kg36vKlXYPnGp1QJXygs3d21CSy5IczaZBtn9
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr4196378185a.26.1798566279587;
        Tue, 29 Dec 2026 09:44:39 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr4196374785a.26.1798566279018;
        Tue, 29 Dec 2026 09:44:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:17 +0200
Subject: [PATCH v3 1/6] dt-bindings: interconnect: add Qualcomm MSM8998 NoC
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
Message-Id: <20261229-msm8998-icc-v3-1-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KHcHo8A3s+gD4GC4EI0HWCTgmO97efWPREPKyilyOwQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F7Cxqt6R14bIn3bj354iAVIaEXdHDGdudh8
 /Im04h4Ni6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxewAKCRCLPIo+Aiko
 1aXLB/kB2OPaoXj1TybvptLgWAEIGgSrC2+lgwnrUSI0/5t3XplaqsS/qaXSgR9RD42AuhdzO7V
 ZysHz4ANdOWBunXJXX3XNEtXgqA/Mrg8Yu/xay7JGQ2hR1j9audzB1rI/8knXJcQjzDZ4dbIFz/
 hWKVF6uhegIWuI0b9+Ud63kMxL9O7L+bRoG6nN3xljqWMxCz0s6v6w2h5/mlvsQMYHuSnOIwB5x
 nOhurrOiW32ZTsRzt4UA2bWXdxOuZuPxj2LDx40CpOQ2/s2UJMuu/3r7BVY8JGvvNeChw3XvIWe
 ZwGeMvwqcLuNhuYy1RlkBmO9t7DMwQgi6eRug6mKJGYONvUJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX7vSqYmlzdAHB
 Bo2vvHrb0CxQZYvGFOainMABhkDHT259PgsbVuSENcszxj1Mm8I+5rAE0vIEVRzT1fmvZ5CV6zl
 RrcyY0JSipGj2mD7gla8aIwKWfoIPM0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX8BN6knGAjqV4
 1kOeq7iG3HO9iqx45NeBsi8Ad/csWD3bKQ9FxC0b3vYHZaXFNrJAcESMZhh51LBfaGe9Z8bIvYE
 jsoCOdCqXsk6yi7iJanM03XBBEyRPd46isJpcF3k8ySRwpl+qfveRrsNQ3KN4FVi+lGGluIUd6V
 Xdmmcm+FHIOKA1L1WVe6IkCA2zcDQ3gIkG9qqZXYRVIskOrXIdrC4G1eMmp3IAVRoiQ8b6uakAg
 Hd68AZdzzgGOsk0mOZiQ8eqSh37xc/X+7ugb04BbCF0QFscFQTL1KCU8rQfBxsAXzF1Cmm6H6dQ
 q6XgQdL6xxakRIuUizZG8O2U6RFUhHHwLNATUIfhAYOWchy0Q//ka1jAp1CiN865WpOAAPMMOcO
 TvIiSvbf6OxOofqhNark5oSqvp63fg0M8SNsHZ0LI9uVvH0j77xhSoWPjII5mXijATPH0BhIZ/1
 KdXhc1XshRKgTWyQqng==
X-Proofpoint-ORIG-GUID: AKzXYFR9CUEJcJ5qKNmwW5enDyZJ7fgO
X-Proofpoint-GUID: AKzXYFR9CUEJcJ5qKNmwW5enDyZJ7fgO
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33f188 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8 a=VwQbUJbxAAAA:8
 a=kNsqxtqH27HXRJ2h9KoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

The MSM8998 interconnect provider driver has no device tree schema, so
the provider nodes it binds to can neither be described nor validated.

Document the eight MSM8998 NoC devices.  Unlike the older RPM
interconnect bindings, the bus clocks of these providers are RPM
resources handled by the driver itself, so the device tree lists only
the interface clocks.  The MMSS AHB NoC is the exception: its bus clock
comes from the MMCC.  It also has no register range of its own: it
shares the register space of the MMSS NoC, so it is described as a
child of the latter.

Co-developed-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/interconnect/qcom,msm8998.yaml        | 193 +++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,msm8998.h    | 133 ++++++++++++++
 2 files changed, 326 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml
new file mode 100644
index 000000000000..3e3a947f27ee
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998.yaml
@@ -0,0 +1,193 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,msm8998.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm MSM8998 Network-On-Chip interconnect
+
+maintainers:
+  - AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
+  - Konrad Dybcio <konradybcio@kernel.org>
+
+description: |
+  The Qualcomm MSM8998 interconnect providers support adjusting the
+  bandwidth requirements between the various NoC fabrics.
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8998-a1noc
+      - qcom,msm8998-a2noc
+      - qcom,msm8998-bimc
+      - qcom,msm8998-cnoc
+      - qcom,msm8998-gnoc
+      - qcom,msm8998-mnoc
+      - qcom,msm8998-snoc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 4
+
+  clock-names:
+    minItems: 1
+    maxItems: 4
+
+  interconnect:
+    type: object
+    description:
+      The MMSS AHB NoC shares its register space with the MMSS NoC, so it is
+      described as a child of the latter.
+
+    $ref: qcom,rpm-common.yaml#
+
+    properties:
+      compatible:
+        const: qcom,msm8998-mnoc-ahb
+
+      clocks:
+        items:
+          - description: MMSS AHB Clock
+
+      clock-names:
+        const: bus
+
+    required:
+      - compatible
+      - clocks
+      - clock-names
+
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - $ref: qcom,rpm-common.yaml#
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8998-a1noc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Aggregate1 NoC UFS AXI Clock
+            - description: UFS AXI Clock
+            - description: Aggregate1 NoC USB3 AXI Clock
+            - description: BLSP2 AHB Clock
+
+        clock-names:
+          items:
+            - const: aggre1_ufs_axi
+            - const: ufs_axi
+            - const: usb_axi
+            - const: blsp2_ahb
+
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8998-a2noc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: SDCC2 AHB Clock
+            - description: SDCC4 AHB Clock
+            - description: BLSP1 AHB Clock
+            - description: IPA Clock
+
+        clock-names:
+          items:
+            - const: sdcc2_ahb
+            - const: sdcc4_ahb
+            - const: blsp1_ahb
+            - const: ipa
+
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,msm8998-cnoc
+            - qcom,msm8998-snoc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPU-NoC High-performance Bus Clock
+
+        clock-names:
+          const: iface
+
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8998-mnoc
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: CPU-NoC High-performance Bus Clock
+            - description: MMSS NoC AXI Clock
+
+        clock-names:
+          items:
+            - const: iface
+            - const: mnoc_bus
+
+    else:
+      properties:
+        interconnect: false
+
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,msm8998-bimc
+            - qcom,msm8998-gnoc
+
+    then:
+      properties:
+        clocks: false
+        clock-names: false
+
+    else:
+      required:
+        - clocks
+        - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
+    #include <dt-bindings/clock/qcom,mmcc-msm8998.h>
+
+    interconnect@1008300 {
+        compatible = "qcom,msm8998-bimc";
+        reg = <0x01008300 0x77d00>;
+        #interconnect-cells = <2>;
+    };
+
+    interconnect@1740000 {
+        compatible = "qcom,msm8998-mnoc";
+        reg = <0x01740000 0x10000>;
+        clocks = <&mmcc MNOC_AHB_CLK>, <&mmcc MNOC_MAXI_CLK>;
+        clock-names = "iface", "mnoc_bus";
+        #interconnect-cells = <2>;
+
+        interconnect {
+            compatible = "qcom,msm8998-mnoc-ahb";
+            clocks = <&mmcc AHB_CLK_SRC>;
+            clock-names = "bus";
+            #interconnect-cells = <2>;
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,msm8998.h b/include/dt-bindings/interconnect/qcom,msm8998.h
new file mode 100644
index 000000000000..3eb571e65554
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,msm8998.h
@@ -0,0 +1,133 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * Copyright (c) 2020, Konrad Dybcio <konrad.dybcio@somainline.org>
+ * Copyright (c) 2022, Linaro Limited
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_MSM8998_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_MSM8998_H
+
+/* A1NOC */
+#define MASTER_PCIE_0			0
+#define MASTER_USB3			1
+#define MASTER_UFS			2
+#define MASTER_BLSP_2			3
+#define SLAVE_A1NOC_SNOC		4
+
+/* A2NOC */
+#define MASTER_IPA			0
+#define MASTER_CNOC_A2NOC		1
+#define MASTER_SDCC_2			2
+#define MASTER_SDCC_4			3
+#define MASTER_TSIF			4
+#define MASTER_BLSP_1			5
+#define MASTER_CRVIRT_A2NOC		6
+#define MASTER_CRYPTO_C0		7
+#define SLAVE_A2NOC_SNOC		8
+#define SLAVE_CRVIRT_A2NOC		9
+
+/* BIMC */
+#define MASTER_GNOC_BIMC		0
+#define MASTER_OXILI			1
+#define MASTER_MNOC_BIMC		2
+#define MASTER_SNOC_BIMC		3
+#define SLAVE_EBI			4
+#define SLAVE_HMSS_L3			5
+#define SLAVE_BIMC_SNOC_0		6
+#define SLAVE_BIMC_SNOC_1		7
+
+/* CNOC */
+#define MASTER_SNOC_CNOC		0
+#define MASTER_QDSS_DAP			1
+#define SLAVE_CNOC_A2NOC		2
+#define SLAVE_SSC_CFG			3
+#define SLAVE_MPM			4
+#define SLAVE_PMIC_ARB			5
+#define SLAVE_TLMM_NORTH		6
+#define SLAVE_PIMEM_CFG			7
+#define SLAVE_IMEM_CFG			8
+#define SLAVE_MESSAGE_RAM		9
+#define SLAVE_SKL			10
+#define SLAVE_BIMC_CFG			11
+#define SLAVE_PRNG			12
+#define SLAVE_A2NOC_CFG			13
+#define SLAVE_IPA			14
+#define SLAVE_TCSR			15
+#define SLAVE_SNOC_CFG			16
+#define SLAVE_CLK_CTL			17
+#define SLAVE_GLM			18
+#define SLAVE_SPDM			19
+#define SLAVE_GPUSS_CFG			20
+#define SLAVE_CNOC_MNOC_CFG		21
+#define SLAVE_QM_CFG			22
+#define SLAVE_MSS_CFG			23
+#define SLAVE_UFS_CFG			24
+#define SLAVE_TLMM_WEST			25
+#define SLAVE_A1NOC_CFG			26
+#define SLAVE_AHB2PHY			27
+#define SLAVE_BLSP_2			28
+#define SLAVE_PDM			29
+#define SLAVE_USB3_0			30
+#define SLAVE_A1NOC_SMMU_CFG		31
+#define SLAVE_BLSP_1			32
+#define SLAVE_SDCC_2			33
+#define SLAVE_SDCC_4			34
+#define SLAVE_TSIF			35
+#define SLAVE_QDSS_CFG			36
+#define SLAVE_TLMM_EAST			37
+#define SLAVE_CNOC_MNOC_MMSS_CFG	38
+#define SLAVE_SRVC_CNOC			39
+
+/* GNOC */
+#define MASTER_APSS_PROC		0
+#define SLAVE_GNOC_BIMC			1
+
+/* MNOC */
+#define MASTER_CNOC_MNOC_CFG		0
+#define MASTER_CPP			1
+#define MASTER_JPEG			2
+#define MASTER_MDP_P0			3
+#define MASTER_MDP_P1			4
+#define MASTER_ROTATOR			5
+#define MASTER_VENUS			6
+#define MASTER_VFE			7
+#define MASTER_VENUS_VMEM		8
+#define SLAVE_MNOC_BIMC			9
+#define SLAVE_VMEM			10
+#define SLAVE_SRVC_MNOC			11
+
+/* MNOC_AHB */
+#define MASTER_CNOC_MNOC_MMSS_CFG	0
+#define SLAVE_CAMERA_CFG		1
+#define SLAVE_CAMERA_THROTTLE_CFG	2
+#define SLAVE_MISC_CFG			3
+#define SLAVE_VENUS_THROTTLE_CFG	4
+#define SLAVE_VENUS_CFG			5
+#define SLAVE_VMEM_CFG			6
+#define SLAVE_MMSS_CLK_XPU_CFG		7
+#define SLAVE_MMSS_CLK_CFG		8
+#define SLAVE_DISPLAY_CFG		9
+#define SLAVE_DISPLAY_THROTTLE_CFG	10
+#define SLAVE_SMMU_CFG			11
+
+/* SNOC */
+#define MASTER_HMSS			0
+#define MASTER_QDSS_BAM			1
+#define MASTER_SNOC_CFG			2
+#define MASTER_BIMC_SNOC_0		3
+#define MASTER_BIMC_SNOC_1		4
+#define MASTER_A1NOC_SNOC		5
+#define MASTER_A2NOC_SNOC		6
+#define MASTER_QDSS_ETR			7
+#define SLAVE_HMSS			8
+#define SLAVE_LPASS			9
+#define SLAVE_WLAN			10
+#define SLAVE_SNOC_BIMC			11
+#define SLAVE_SNOC_CNOC			12
+#define SLAVE_IMEM			13
+#define SLAVE_PIMEM			14
+#define SLAVE_QDSS_STM			15
+#define SLAVE_PCIE_0			16
+#define SLAVE_SRVC_SNOC			17
+
+#endif

-- 
2.47.3

