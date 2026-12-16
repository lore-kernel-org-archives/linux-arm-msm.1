Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429209;
	b=DvLRKiavDyLdKNhy0LM6cN+kSrUzxO5spVMJq0hwqrZH7BcUaACp1Eap0me9zdWTObKf
	 NcBBqKKNRduGmYlHeP34IzZdaBqm8K1NptQipiWtg3i1dgLOdgRvvSl5a7/Y8z8EL0b+D
	 ICJaHc8BxWJ1zezDyd4Zqc8/FNXjvk/AN/o/Ccjb1nOusJ24Ju70TbTr6WLD6ayl7w5to
	 29O4PErCq83xj4LFKYviwxrYiGk0t3l6o35JTo8M6bDj9QwRnJNqdT0ABUB6iKeIRBWg/
	 nLw6+eOwWdyJpakoGGDVO5bfF4oFTrGq/qRuBBXnqQKin1gYjIiP69CXjyyzEYoHuEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
	b=L/KxFJZQQC0Hu0snZlZsTOVNHay2+Pw3H5C6ihV2YuguNFeq5T0pj4t5k8aSsXbghmx+
	 6rBorXvFIDevx6gitH7I+8jsy+BD248BsaoWOl30wv9ylCr1l3bxjX+2w+dB78nfp8TBT
	 YUaCn68IN06otqtbhh+evPTRDE4YwIloKZ2oORhw2jGH0sElDOc667CsrMo5HN0EPk/Nw
	 YfLw9/b6P/YoF9PlvLeJWsG3nLCeYDzu03b1oBLY9WYPQqIY7Q79IjR1KgzLO5kykG/8A
	 kU6mypyr7RCcn9eFIpTJFpfgHoE4Mzb7Hgep4H0nGkBbLIGmjWC3eBP1wAo5wW+VLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlggfccU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG72+08;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BC8606A329
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BC8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HlggfccU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG72+08
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavGO102025
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=; b=HlggfccUasHTGgpQ
	5ulCqJUQ2y4zwYcocvBzLXDCWQL8WWIvJRoa1NRtskvKdc+1hEUmMaNjIBOOCJrf
	W4QYI5JQ7qBG/aJagazafzQH7zE+cpysdxXxpXFk3HAMmVuHMLWrGVgUm/JQhgTk
	/3zgnSaMCTL0CUCsL5RwUOOd0v57o5INKJN52wlxMCVw8gtcXqwnRZLziwO39d+v
	3PIGHbZ37SGFe93k02Gb+f+YysOukM0E0onUcUDWa9qqCPYrYG5yyD/WtD8sT0mN
	HOTOqTDscT3+MzJ+jn3hehPPgmFv0UDn5dvJX4BevfYtihWmhF1hm+YU2jCWOMPn
	43u4tQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrnhg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:53:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602bc25cd4so28045041cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429208; x=1798034008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
        b=ilG72+086swX8Pk32bVkv0WoXJ978HizpUcx4LwnfYjv/Rj0Usg0VlWdOTrpgi4vGC
         Y/uZDtA9S+OVMe8gCF7T1u4pbCz2nF3e5SZ3eg9RI4EahB4fpeoDOJcvdUr8SfkXw+cO
         gtulW3d8R6HhoRYyeJ7fWVDqW+cWLgObPDd9S3B0BIfvZMvQxFosNeaZd58g0tHVifZE
         hnNOxA1zkS9YNKRlFoTj6zh4bctzG075e7zwow9BPMRvYBP7APOfVIB6CrMB5pOJ2koP
         vZIZPwfR6LUdVKJdwValfDYxmKdAKMgmI1PjvmwBPclOORmFfb9RUmlTc5TKJ0mDc8IU
         8Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429208; x=1798034008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYIKaNGJs3g3NdlCsj16TRurazCgIweHhqrvOpNwfdU=;
        b=Z7AtWG3GxVcI/NG+Dr/4UmlfyoqLf3jj5x8ZC9A44K2i4plN165f3eBLVz1zKlVlmd
         RHW4x4vz1tqwM14I0WW5fAdXKwZEkaFuBm5xNlPLBJ121l+/+hpH1x9dbo8k40eZs3uZ
         6Q6p1Cfn+vTgjn07kO/PkgMzE4JZIJz+eybeRqrBNrNcR6/xii3spnlQkgf5KWT/q1Rv
         EE7q7aByvdjq5o9v+pfAYdgcVB1xBRpFdJ3+aiT45LpWGikP25U+xZeBIRUM8FEIk5ni
         zZJjVuqvuRU8nsD2n65aZ7byq/wNE6PqUgm207kR/udqiQYfW1KMQ6qOLsoaBqAGB1TP
         yH2w==
X-Gm-Message-State: AB4q+uENJkG8XLINv6tSG0Lc1u4ph5KSZ20qrFUvaAlYI3h1Gvuwh7s6
	7y+moT3PZjxTnMupfDRO/3QFXEYPvUn+JLDGtBtVwkrqsJfrmZJvZZe0hPdeczB3OruMD6z4nOu
	ZvONdrbDHh9Hcn04u9PG4C4M2avX3ENRH84qiK1CJDlEosgDJtVmg1XYcHcL+2hnSHOlj
X-Gm-Gg: AZFdTZduB08L8HkirWp7NhzSCGbDyuMoetkwtBYsD0niQ8n7jyTNMdBCNm+k53Ib5f1
	pbB3BlV/Gkd/dlgHCxL4x5eWQ665TxbqYdUrEkU/BRL0mE08Qf1UTcQg7x8uH9z8mORyCfi4KsG
	eNoJDcZ/dY2TTldRSCtdRJWqG2y8As8g4CQrl/IAqYCoU02X0em0uOLbes82rndbUx7tGBxtJPL
	VwqYcxY6o8yMEEEFXWEwx1ED6kXf4FlzhVZjG8c0zmv9TWqwsOvZbo6DrrWduQhjCC1juG01xw4
	k0S4lbcZ3W10EVSI4WYmxbw475PTJ163euXtl7aL6oFyIepMsOnXdpP3tMyJbBYMaOQgUdEH0hd
	ZU7onGTblRL/JFJOGFKQGrKlnLtKaO6bjyts5o3HK7Fz6zMmQHmBCaQq5BtqDgS+HKzLD6sKmyS
	7vPui82zeoqxGYwVTku/LLMCpAQ/eUeYgaWxgxAqJu6h9GMEF72x2+a0Ly1ZJHpcn0TxfWUlHww
	A==
X-Received: by 2002:ac8:7146:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5603dd14ecbmr43615071cf.42.1797429207835;
        Wed, 16 Dec 2026 05:53:27 -0800 (PST)
X-Received: by 2002:ac8:7146:0:b0:560:3d47:68bc with SMTP id d75a77b69052e-5603dd14ecbmr43614491cf.42.1797429207224;
        Wed, 16 Dec 2026 05:53:27 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:26 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:09 +0100
Subject: [PATCH v4 1/7] dt-bindings: arm: qcom-soc: add Seca to Qualcomm
 SoC names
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
Message-Id: <20261216-seca-base-dts-v4-1-2a286681f848@oss.qualcomm.com>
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1799;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=vL+sZmlm9BcJgGS14cozkrZzkCQXR/ZvwXCxgz7k0Hw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfSvB4z3g1jd1b5lWBz1u8XI1abUT/Tvkb3S
 XZmQ4zSk0WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0gAKCRAFnS7L/zaE
 w1hQD/4vDR6Cq/hUgovMY3ESO3jd7DuizyjEgEHQlfyZjgPYwLNgHzxVSwRX4tnb+Dcfshynv7Y
 9c+1PPmL1OS7ENEVtOHCfd1VjIaCuDfu4YqT33nR6nzimJf8GlNMHJKhWSFzIma8v2aZYZDcJrd
 /cRy31/MvtzDBvVHfzCp98aOD6iGRWmiTK9ti/EqpMGzuiegYrWL2KfJVPV9Ia0yQXA7MFor71t
 +woidvOT4LskAZF5T8zVCKvN2ym5yGZ94dYHf/NKkPnT+SriqmZYlqSi3YD0UyNXmUl/OJ8o863
 G9FIj/clOZOFEsdBrpxpaNWfmygPxBkQiz2jr6FAL+GnJ8rhJ209j4yzjPi+GPsFe6ulnm28Btf
 6UY8wh3/Zj1acUzy8jsZX+8chIHtMxNRqa4c12BXkcedBD65JB99+V73bNq4HQhKI3FFFvS1haF
 9S8ScMzf8yLauvfS83yNvSvRMkrgSe31/K0mAGG0cAF7TCFbn2jQBBvmAwUyhlVD0q5VadNDBsf
 0ESNyGRQphBldp7uJY/dDDsUmCxKR5UTxJ2H0//OQXgWogbMfFhjCk8xNUFCLyFdsC9phnhrWpl
 mAvpsAdhTKlhGJyaDOCDBbs+LKSnqssF+PJsljoPLKuFNIOCsWGCtNRi/923/pr3v7yWqurk/7r
 vjb6d43cs/EFBEg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b2297d8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=8l8wDyWti4VYtbCNNUgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: 5CrWsRwu7cw0p68PzyBpbANIFp4x-uns
X-Proofpoint-ORIG-GUID: 5CrWsRwu7cw0p68PzyBpbANIFp4x-uns
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfXx8hr7h5n8cHc
 PWdvHuAsc3bxvG3KxVjYGuCFoy7S65mmAP7fXphu9EYnU5pqqjIk044wt4qClsYV4wA+qPrCQPE
 2wWIRtT8N2Srd6jf5BjRYhHExEkrdWHh7fro3UfMdhSZijQB0CJwtySQy9f9jX4ljHk4nwHji5z
 8X5xzvq477+bEuHhxCuyXwP5jtlGwjuBtRKOWOhsvyM9dHZfPCfOMhpgmOg09ZKHtLUoUqs3qgk
 U+rJo9NoC6cIG08SAPJnjUEtMNogHliLBowiL07bz0nZi3IbO3nJmGheAJ7zV07miIy6EIcTojw
 +7uwLADTu4ry4BYzWZ+IdmLPpaXmSJBB0grKQon5WR4KtBbCJ1BZyuio/eefDPrimFS2/gqwxq5
 V8uPMEqZMIgOAGARc71sCbsFXGmR/f6P8Vv1o9DOD5p9hoE5iLv29eWnhVl6g/m0Ry+HS/niYzr
 DlQ1leDhK9/6fX9Y3qg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX0YpgBNgA5Nzl
 X5tB387oAf25MMShSzyii8CJFEPwyg6akmQFwuSa7ZOBgQkKl0/iudHSMhaQnOatSLd7H7sUZ2V
 KklaHI7eH7DF/FENGSLhqMvYQ3+uWL8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
compatibles are checked against the SoC naming convention.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f02c5e5be624bd77ad8161364ef62..d6032309e18548e0137994b3245a484f479ebc1d 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:

-- 
2.47.3

