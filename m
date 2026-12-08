Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758204;
	b=GfBU8PzJ3NbHJ9zQznK69o/al4+wjOzUym+TROLq+x3VyhxMqc4OaIyt+zDXN/qvmyTh
	 TDtZQMbIiYkLbhCQ8uouQbpZIrgOCaHg/xJlifaY/ly3AGCwtPv331v8QjNUHPbPW00aY
	 imOkN5FUhCgkH1r6zHF1V2qGWaurDps1zEmDWvVVDSkHAbM58QUGmH5RTxK4NrBVsleM4
	 E08lHmcfeK5nljbKvBw3++CaXAEwZa/5fmRb8HwyYY8DB/5AwwtTFWLvjf4YGh8+n9qbX
	 IzN8Hg5tL8U/aS4ssjrepaMffLojzjL489c4KRGybDrWuMVuhFpU2EIma0AHoaniRaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
	b=kk6RwGyez2aZFRmoq2CwkQWHKb9G8QxL8u9Sfrj0PUOA7gAI+q6bT1LhcFb0VNZBmtB2
	 gB5lu+9ajoiYwNjBMgM7qRWI7bA/A5TuhilZn3x27+Rw/aIPJqs6BKen9TbrPLCCjibgx
	 H3XVsAQtaSHMNPy8wZLcze10fV+F2H5ifpEWbBqKBhSFV35c1JLy6nZLlAF4IIGl3cmue
	 YM4xZxP+11VmuGCXJImkj8/hDzL4tPvyjmsVGRgOpwxw5sYtfKXYFI4/mGfIUJzYYzDqs
	 33E0W94bfW7zP4T8/e+FlT6U4qrl1MP6fOvKTB5czo8TX6bsXLbghu9YAtJ+QOBWjIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aIZtFIx/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612D9606A684
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612D9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIZtFIx/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqPUx1005156
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 19:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=; b=fYADyrc7KyhBpX2J
	amqGDIliUDs52Ge3yNLj2Iiuhf8jqPVROR+EcpcMfj1pXOAFmYU4ajBpZasTTFiR
	cF83gM3RD/UjA8uvCF8xlnbMOJt73J9TazBRFa/mtOJB4PiJrzsI0+g0T+8cTPoT
	VgC4nSNRhP1eppvYJ6oBML13uNxV0gMV5EFonQuV98n/4JPSG2EUBWy/qDqZL2nK
	R21mNF2TJv68eMofmoKjlK9CxEs/tZ6NMv1TOIMWQibcx5OXUeTg+jj4LY0zypGL
	GDNFyUcfSft2pgIOuOGIZov7NPPalL/GHEtjyVqt9yGh0CuEaD4AIiomAXfWXv9/
	sAKFMg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav9ghe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:30:03 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db1419baffso116224137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758202; x=1797363002; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=aIZtFIx/8VJ/zIEiaqlQuRlvP7n4T3T9YU3GQac09LacfueNgCEb/oWNLtaUf1DuRS
         zhXwIGWoo+OTQEdg6WNBbDfNbcjoiJsJRQYPdW6kqSF9v+RDAtsmN5LKvH2vBNou7OOx
         w3P/BVtz9rlhJN1ZA3orRbDIDKFiPUKl8FlZA5QYrt3KmrW9t3GvpseYgLpiwbF/QEOj
         v991NTLItGmI2rzUkGbTnHFmQ/lUd3J4uHkwfGWHDXhnbiUAxRGpPg8zRO109Jz6ygkC
         RyWQOkyf5ynQtujpm8l0i2uRF9FbKzjN7HjNlpjk6uVeGlP8jO5pu8hDSphcEhW+Fp/+
         MB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758202; x=1797363002;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=ctoT4/2HbVVBthPdnnpIfLeKy03tXjxm7eOjOGNtKfgtcsHCHXKHJ5I2dFQJlIww/2
         Pwv5G2a8p1UMgY0NohIxcJEeiYG+AaVCaDIg2mnUgPCbUnK3+KIN1DvNlAIXqP7hck+Z
         yc+GV252swBF5a6ssFtHvpyIfiCzKQDLlS3hz+mu0ZHdX20dfADtGHHoZBR+wWxMsd0E
         Z3nDzRXIUeaNJLRqb+jl810KyAqXSBP9kC0R6+syQTmh2STYIUe6W4WEOIKtEo5uy/ei
         wXzKyG63hiOXFWLmk05TwsSnzYAvBLwxxDMCzSL8cgVsPobBTA5owyWld4uNMA2/p9HX
         y2WQ==
X-Forwarded-Encrypted: i=1; AL+hErGo8gpWAiOt+liJFCbYI7YJm1PPbLi061AYtLbDaO5pfPaKiaZbFhHdl3RRujz0amF67/VypI8kOkwmrSRz@vger.kernel.org
X-Gm-Message-State: AB4q+uF9qxR+Mrf5HLMnEpByD/d0oIfhwg5uX9hIeKDitIgKCAxZqD8z
	9RRuEDpNZ1p6fDfvBdtHHDixu1/hr1eZFaktckUuOTAZcX2OQKxRcy/nTtxWFHQw2BSQU+d1QGn
	Z2qTZsBCNpOJJ3HRkgTt+wlc9nwARIp+Idn8wCwEUHKV0S87nvcuxJvr1sgYlbmkP9ruN
X-Gm-Gg: AZFdTZfhqnaAb7RbvQyUP1iVsXTLiscuQ7y1OH6GnfV+gBX2JFgZie2sSYRRQJg/2BV
	6UqoigmhewSuAMdTu0Ygy9U3NqrKYDCQBdAL79TF14MoJ4EMctBlJlbgtNlzZY0R+178sFSvLx9
	uMGOk1a9+/AhKEGxT4c+wkhqmegVd2NLsLaeZbfVMrwekd7nyPx11OA67i0GJKRJePvYsCG3DOn
	pwPuaMEgjm+V1EcKa4uc3a5fI4pDL1zSYA21M7T2U6bzCIAJFHpeOnAjOJB3Vscp/2OFZPrVfm0
	Pd5c9KPNgIG5bl6eWPJRgANiuNIDo6BaAm4Ql2jW6XQxhdgbFd2gzaonEkStnuS+a/Y7QkNZP5w
	EgCpB5gXbaqoy6C3aVef4s+fFO+tign6F1+u57ejuIaJs0HCup+x1pbSB
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226848137.2.1796758201882;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226792137.2.1796758201081;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:00 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:47 +0200
Subject: [PATCH v3 1/4] dt-bindings: embedded-controller:
 lenovo,thinkpad-t14s-ec: Add Gen 7 support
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
Message-Id: <20261208-t14s-gen7-ec-v3-1-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=aW/Ws2tcO1sy5bYtB2QMD9F+QpXYhZTfqTiGgY5aZZw=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqxVPBHtCy0orzcSp8KxMuPs+un5CPqpnjSM
 SBYebf+HViJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhasQAKCRAbX0TJAJUV
 VmwID/oCABPQsAjorUE7PwFwsT4bKtbNyvk7mwBEDBaTAv6/srU/i9/ddPdz2EP823xGDuFnKE7
 fCifpOy3t9JfIfLXfIBp9wm3U8gJKfdwXrYUl8MSlqXfjlBryG4QWacIUr94IXSIQj5CmpI9Xqz
 PIrId4vt6P3wch82GftBwuwI7Cgl4nGGM7c7Nf9ZTWeg+ybCpjEkyJJpWc5aYj5A7xqtMi1g7jm
 WQg0sq+XgG/hhEXlIAG6hqcpusrI8iVBBOT2+uOH61Uru/DnONbxX7K6KzhzgSgGvhsnAeN0vGB
 l5lFVOO5Cq3r+YAtFhGrnv0y3DmWqUmDsLMlbh/vp4JNNNRxxxXwRR8wKgQNTJHCg4+ZB/b8uAL
 NAiNArBlOfervFvM5VZxmFhNvEMrnrNyQn5847nc3xUpKzB2UHBo1EACDhcNf7qONoLqFos47zs
 UbAec8f7cAibZZI9L5EFIJT4Ra5B2/sytM0BzPzEp069DRWAfHjtf43A1ODC+E20/w+QqSCKreF
 g8yDe+B1QeHQ7lI5+ev3JnZgfBur0HF75A26pyM0sfzALbmLvL8DFtAJUPK7EKGcRg2AqalwYbE
 ZiLb22mwDKVZKXZbqM9UFlbWdm2IDazsbf5IbYMKfpZFGAnxd/z25h9hRbwFmERQQgzuKFIrUhU
 /gYi158gJcjrjtA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX/nYBCNSXqbRr
 GdA3Wz9T0rJrvKwjnQBUT+004SXyJ2p/DhskW5E/KTVICccgAf2PNb4tSMCp8odVGupK31GVNG+
 DZoyoZYrN+Pd08sM/baXGnARkv9/4Pf14lHuX8rHuuIqcFQtAZXQztpU4SrdOlcrLb55sPjML3/
 j4L5yuv53SX2LjnGA01rHreqIN+ByLxuWvkBRX+YmsfhEFCLq1qQWk2iTJFvYH/cYsBmmRfPjKy
 PLhNJAkT5ha+oChiAC1YlR5tAhJ9wGrhfjOdaKGqzIn+yvzhXslTUnjllglfcvW7TZj3bO4BzCk
 bDb9Eqwf2PY5AjwBQjT35LJXr5GDSQcKR0nRGwHNKUgXi6YQ+tvsRo54g011ZdnXszgk+ujrTVO
 PYGtICdyGYO+/IqOte7QOkrU5DKb5bsivgCJpcjVHkYbtQyeCZVg5JMlG2UV887VY8lwpTBSQMo
 O1f5vqI5qxvyMu5moYw==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b185abb cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=uZMt55wJAR8SEHwxpHMA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: 0FLBXAGe9j5jGbZaezKQKs3KcGFCeLQc
X-Proofpoint-ORIG-GUID: 0FLBXAGe9j5jGbZaezKQKs3KcGFCeLQc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX7NrL+xHNOeJn
 RbwD6lBkBB2L+D3nHIkkZTlH8aEou3YN6cxnEHUqf0dygC9s/OAOr0QfA/x+4T3nYkrVEt3e8PD
 5CmDZcp85p+kX9N22a0xJXQO6SitUY0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The ThinkPad T14s Gen 7 (Snapdragon X2) has an embedded controller at
the same I2C address as the Gen 6 one and reports the same kind of
events, but it talks a different command protocol.

Add a compatible for it.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
index c87ccb5b3086..99e5e7ae3cb6 100644
--- a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
+++ b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: lenovo,thinkpad-t14s-ec
+    enum:
+      - lenovo,thinkpad-t14s-ec
+      - lenovo,thinkpad-t14s-gen7-ec
 
   reg:
     const: 0x28

-- 
2.54.0

