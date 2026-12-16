Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429224;
	b=UQmMTyF91JguScmJgYO5tfq/TYw1zn2mjX5BenPsO83tn07Tmra4B+x+UA7sqDq92CMQ
	 wHgItApa/DT7CsuKaFjqBuAhRh/TsdqAWyV+Al9qrDbYpXv49EU8sa+ncax/hMQWbf4OH
	 OoJNaC6ER2EFinp/kkMgC2XJ01lAXhU10mVYUFw2t2vFKlSKkr2L8K2+8ae83j5ousTiO
	 T9t2naPnByhFpM7WjAKy8vlFR1ynAHfmCceD6Ve2OxjtFc7rslLOfvOPGNsPQm7RO7yzd
	 IUvmKVuCtchBULAONvFN67tLIVfGwM4lgKDnukHl58a3CghabNyhBSr/EPPou8fnYNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
	b=nzpSTXEFGdC9avNJ4OUuWeWAvqvnziwxpb/28wV8NfF3ezbVlK3DrQwdlzAcfSsFaa9G
	 336mnIFh9SjAkeJl2I48pEkxh9ishDQ0X7KznOKqm7OpyB+g7zQrO+fp9sShwj4vZlqWI
	 xO/07IF23OtDUxLoeeBlXFJTNToguVPjOOqk6EkoicVN0j2HkZFsI1jWWZs2mKGMWiFyZ
	 RefTNA71Z35qY/NucV+qpkOKSfMOhQI4Cf7GRvmrWhGEuNIHSlyPkMbsFw8/Q6W4LHNS/
	 5pfASbQHSd898bhwQeFS9QIdmvM3VDHsOKKm/8VdTGgEOK4ggJgb7X8wHu5fiziG3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQHinHA1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7C6cZUD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E40A606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E40A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MQHinHA1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7C6cZUD
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3c83380445
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=; b=MQHinHA1sHiqo8zc
	uVWnqth6Be+Pn531p05UxA+Tt074amNnlADRO0NnMcRbRmX4IK8SI8yt6JZG+JtG
	GiAEEGfotpmEharcZLPbXPKDIUDVLKSK2LjAYTHYEqgnDwmHTlqOvFbjY8CNRIJv
	H2K+6R4ZznxcyGW1HlhRKd4AprbfELBfBOVJVDE/wLE2NEn4KlsaeSHD+aKV5O5K
	Bqv3aW5t006pMjofq8h3Y4+rSSJYHVDmYbO0PP5y9tlZNZsW3nzcr8d1Cwn+90ZU
	Cvc5J71blU6yXyr5GJsO1EWGqqFND8wqlf9tjowwNLQIQkDavLgpSrgJWfB4vaNC
	dJcWKg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9cq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso6777661cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429222; x=1798034022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=Z7C6cZUDYD72Nm2rPc1zSbQCN7AfjpVJ9ieIMDbep8SrPR/oQFpMu24V1Bl/USK36C
         jQJTXahwGfcWhiyNNPPwwdJcaEvd0KbnyiVXGhvcCwJdwiWjWLlV+ouaaWy74Ow07iAO
         /E8wPqxEIczXhaU1il4u0M1FpGXlX31aPw1hXjIXj0E9JqlsTp4QWFiLHqxvrTLl0SAd
         6Y3wRIpSoWS5fcjv/9BrgHuqGJsOf0xItxigyXXVfQaJLdf3PNbEQWra2+4P7IJHRXEx
         EazmnxSRw6Nl6YzuOM4pGZt4d9DnnHgXVz0ddOPy8+AWvCvmkZgKUQGc2/fh5lgBj6Ua
         eWCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429222; x=1798034022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fvKXQomllYBZuXG24TRBDTIJm+oKTMFuybjn2u8UFgU=;
        b=Huxp+1d8IR3s0dfBspTAE6XQAuMW0jE4AfJSHQgF8Wx6ySt61TXMBiENKl9ZtSnd4x
         of8DrU88PRAkBhVP1y4Dq+LgADYWo+0YHh5H0Y1EMDt3Z6/nYbA80diZwI9AabnnDuVy
         UqQlOCjhYGUlL8qxqW+8p3zcZVphIae5FIDGwe2f7nYJ5M43Am33NozKk+zUUgfSD4JS
         zJnHHnuYo1tJG981HRWQGW6dhFSOpcdc0yhaPhZl4mfu750YflqicX/EwpY910aUq6Qo
         s1pGOKaD0gITMb780FvthDla+P2iLslZ0wRFb3zS9UidV6wT1MGq5lfTiJFVKq0fYNQy
         XWOg==
X-Gm-Message-State: AB4q+uHcz7Zfzohk0XRupN5XT+i3QIzEzpI9sHW4yDkQcerahDAcKkFt
	pOySEwYmdZpxPdN7HkH/VzquPpowdnj3gskvv1ucLdLV+0GNQSCSrfOOy6RhMWEpvyAD7DXLUv4
	0C2CNZ3YSkSePAv//LPjZGS/oCXeY//oireqSx5N3O5SrGudIvzybsQ4kMeaU5saYgNa3
X-Gm-Gg: AZFdTZfc9Xuvd9NK31v98CWq5YY2NfTiQMiVK/FkH0Tpr7guHndi+HLjJwjJAMs0eyD
	sCYoahiKCDADBtxlPnzYZbSaMhTEfVgjDXIhS2/SDy72EEerQO62O4Okr0SABiLWb02cjih4reZ
	apV8KjE7qvlHyV0hPj51VWvQqJ/qCBqtdg24bO0o3Ckzc52WdKYE0KfNi54emD6c0XIv1EWE6G0
	HeGKV16ID/xHhQbtIatRsMC0w+kqFG4/A0spQwf5p0JnI3Un6ZaMOcP/Q0msdrPrd29khGnV3+q
	Vne0PIvFv6RV6SsJDNuzugBrBP1pwY8xu4QMeIF3zt8n6/hYEqtiNd0ArvCN/gVxoabOvgBQtb4
	GRklt2YSDqrfuTtlCMnWli6iyNf2hbXp1XHugWVTIY+rBVOaH5wyJBP4TfHi83CgH5nnxE+rcUj
	qlkA2VW+h7RufqsF/ULCBTSkrjU7qpRr2KfF6camdAziiOPr4TriU2oNBHd5iGaDJxy7p5pZkzL
	Q==
X-Received: by 2002:a05:622a:356:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5604604d972mr13065601cf.75.1797429221566;
        Wed, 16 Dec 2026 05:53:41 -0800 (PST)
X-Received: by 2002:a05:622a:356:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5604604d972mr13065161cf.75.1797429221071;
        Wed, 16 Dec 2026 05:53:41 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:40 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:15 +0100
Subject: [PATCH v4 7/7] arm64: dts: qcom: add devicetree for the Seca Ride
 Embedded board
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
Message-Id: <20261216-seca-base-dts-v4-7-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
In-Reply-To: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5358;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh2hcEJfgkZ2T/b8kUQJ2iPkjfk5qJIeW0NZNZlln5k=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfTZIgi80RiKdI5jJyKvJZGG8PkPpeEuOyRz
 JIcs/foaVqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0wAKCRAFnS7L/zaE
 w5rjEAC5aodWEQ9fUyVI31Z4yEYKNwrVkCYZ14uSqvF5h2aN0E7prgMl5ssr19yzKcBucMUxJtD
 y24IERDC4FQYZXltYBnzQVLRRsoyYiNkyJW0qopNtieN8khj5dxCMabCnkQFf8HC0eADl+H8Zmq
 wQ5cLk5RdsAA8f1sBrN6NPb0FShgqdGAYHv0OXZ+RnbmtxADNkZQYF8nzeQpIg/YtO6GwKyY2RB
 jB6nljZCZvjXlkb22zvPEtvlGHqRbfxdhXqA0lk5R0Kyqj28SOVuRJBtpaCTPiNrtqotyPPeidG
 vd5ZL8cSGyr9pRLOcfHPCLttIgKb9ciRyruzCt2MJ3Uh2X1TOpTusP2jHc4vUsJVBoZstmI8/HE
 H3BKF/zPJRZfgM/14bhlYOmRQrnUZfzPP+syqw5wkdNkt/mxUc01HKZv24MU6uY1a1Dycs+HtAI
 JW24OYsC5uuzvWwsMmXjeGc1iMRjzk5ZAgyOD+K/EfSDj1E3UqZik3d74jHLghqy5rRERl5jcUB
 Pwf1JzGbsT00y7ewdV7V096FKG0WkPTWC4bL6osOLII7sR3CjWUlCTvUEWtK7TwaHpVbsYQczHP
 psYi/SQ57J4CfoNYVp+BoCS0qq0XZlUJgUCfVxEloYyLIKxeeNMcoGn/nKvumwSoVwGysI072FV
 CEpf0fc032Y2Mxg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2297e6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=pEJ3OFsa-j-fOqePj1EA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: ze7rU2inTwV9otMGzjueFTL6JKl3o3eN
X-Proofpoint-GUID: ze7rU2inTwV9otMGzjueFTL6JKl3o3eN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXyhde+WRIcszJ
 gbiqlYzyLwGkA1Ckoja9zrb4veo0PBvXb+g0yMYImKtPzG4w8rAwrhhKD8n4HmZxp2RrtdgHB7x
 JOf3b0pP/Z9kgWfYhrLuLb6hXr6cVwo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXzEDk9zucDxPX
 4c9oG4TJd1ZF7AIlhHEZJ5EN50RbIo8f3/aHGkZoNK0aoFSaChZ5P8nfijr0Da5bQg+wCeEUTZS
 rZ+sC04hfi7pGh5iQLPYw937YLDII/wCz3Dh3Ck5Kz0lKQtz88RMIrmZ1PGK8+E/oQ6AYzCEZdD
 +6U7rrQCCkoqGyQTWdszCEjMDd19OEotYRX/Wbpi2yE1it/E8eJUUpnbAQU11cbCkUGlu+P2+pz
 lCv1TEV6ug+BMqj4KWrSprivo2sWKSG4clDBakGE6eIhvegRe1NTYtIIaFjJHxKQ7tkBIwM1muJ
 9M4mP9T0364hdiQk8LUydXh20SEeEKhLldOlVF+tpr9x2jHbboxZhgOkQXyc23E471kzmU3ZxV2
 UYxZw/K1ajvB63VclkvIqv94gAurdC0EzL7xTgJ3nqqR9HloEfQ/Y6802GjPQVoDnmDBycaiFr1
 Vd7/ByZGAhAvrd7h7wQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

Add the initial device tree for the Seca Ride Embedded board, the
non-SCMI variant of the Seca Automotive Ride board.

Enable the debug UART, UFS storage and describe the board regulators
supplied by the on-board PMICs.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |   1 +
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts | 163 ++++++++++++++++++++++++
 2 files changed, 164 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 994b8464ec64c7c92ae11e2b59fad9b07ecd7f43..a6ead942dcd5e5505bbe72832669d0b1581a24f8 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -433,6 +433,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride-embedded.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
new file mode 100644
index 0000000000000000000000000000000000000000..7faeeb2eecb736bd3733c77ce84fcf83f4f28b36
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride-embedded.dts
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+
+#include "seca-embedded.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride-embedded", "qcom,seca";
+
+	aliases {
+		i2c18 = &i2c18;
+		serial0 = &uart15;
+		spi16 = &spi16;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	clocks {
+		xo_board: xo-board-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+
+		bi_tcxo_div2: bi-tcxo-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+
+		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
+			compatible = "fixed-factor-clock";
+			#clock-cells = <0>;
+			clocks = <&rpmhcc RPMH_CXO_CLK_A>;
+			clock-mult = <1>;
+			clock-div = <2>;
+		};
+	};
+
+	vreg_px11_1p25: regulator-px11-1p25 {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_px11_1p25";
+		regulator-min-microvolt = <1250000>;
+		regulator-max-microvolt = <1250000>;
+		regulator-always-on;
+	};
+};
+
+&apps_rsc {
+	regulators-0 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "H_E0";
+
+		vreg_l1h_0p9: ldo1 {
+			regulator-name = "vreg_l1h_0p9";
+			regulator-min-microvolt = <904000>;
+			regulator-max-microvolt = <904000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2h_1p2: ldo2 {
+			regulator-name = "vreg_l2h_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+
+	regulators-1 {
+		compatible = "qcom,pmau0102-rpmh-regulators";
+		qcom,pmic-id = "I_E0";
+
+		vreg_l1i_0p9: ldo1 {
+			regulator-name = "vreg_l1i_0p9";
+			regulator-min-microvolt = <912000>;
+			regulator-max-microvolt = <912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2i_1p2: ldo2 {
+			regulator-name = "vreg_l2i_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3i_2p5: ldo3 {
+			regulator-name = "vreg_l3i_2p5";
+			regulator-min-microvolt = <2504000>;
+			regulator-max-microvolt = <2504000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+			regulator-allow-set-load;
+			regulator-allowed-modes = <RPMH_REGULATOR_MODE_LPM
+						   RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&qupv3_2 {
+	firmware-name = "qcom/seca/qupv3fw.elf";
+
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&tcsrcc {
+	vdda-qref-1p2-supply = <&vreg_px11_1p25>;
+	vdda-qref0-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref1-0p9-supply = <&vreg_l1h_0p9>;
+	vdda-qref2-0p9-supply = <&vreg_l1h_0p9>;
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 181 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l3i_2p5>;
+	vcc-max-microamp = <1300000>;
+	vccq-supply = <&vreg_l2i_1p2>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1i_0p9>;
+	vdda-pll-supply = <&vreg_l2h_1p2>;
+
+	status = "okay";
+};

-- 
2.47.3

