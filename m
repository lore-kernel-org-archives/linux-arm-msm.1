Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225256;
	b=YKP6I1uqIaXuZtmma33Bb7iZe1Vhr8OX9AKomrptxUN0E/RzjwMY+AQvz7KE14Yd81eY
	 I7T8EGEpqEGTDtb+R65t/Y721erf/FKa3Cxf/B78hiREiB5f3a7O5EwxT6carf5hmKlFb
	 tQPnI4RTT9DwCVL+sCCnx1UIurjlGa8mffCv1egRXuZmF2pCW/dGupXVOkNx4410xuyst
	 exTApVrMqiNI631TLJmNo+IWBN5viA4afDbqsDJtTs4gUG3+PXuGGrSHTpGr4SyAJmg9t
	 9g1ftki5UYJM9MFvOjAstk2kl4RZueuuIPxqgtlYU4PgX6tgxQBl4JWzRE8QJpBM/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225256;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
	b=K0TyagKOMygiDdLJHmnMa1NotwiLKC3oiOuUWWZJLWjCjQP0PyHDwJauUoJeS9iKBenV
	 l+tfAaqSysJ8piyml0Tf6+RjqRS5TXGDJBRNXZQgMb9oGiaX4h1RnL/c8aHB1uVrNz0t1
	 p7pToBjndmClXOrX0FsMo83UMxzpmhKx2KRYhtn/NEmEFpqmwFueDP3X7DE1oA1P0pHoW
	 Hosse+iwq8cfkn1l3h13L+fCUF4evvXezprFVuNDt/cbW1fqX55KdZHKCpZgNWMbOHPxX
	 Z9gCzyxFnTJag7yJuS9DSbg2PlXBtK7qYCDquUSU9qx9wQwy5qQEDi03YJCFZv4rDNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTU4N4it;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGAMw0N4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C2A606A333
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C2A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTU4N4it;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGAMw0N4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQgZH2604786
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:27:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=; b=aTU4N4itGfWRHMht
	NmA8sN5Ya2gVEPy+RBtbKKyvUb9pxzr+VIygpJ5XW3SHBiM6uD/kqsZc6qyD5sz/
	+EUesV6mnqYRq5DFZDrrnUsR4HeAJ5u7YxW+BsceRZ5vOC4ihwUMPkocrv33Q2Z3
	7Q9brEEycA9vHOSEas72OENFXfb9gED6jKJFTGbBX7z8nFXX796EpR/gnAqKIDf0
	ZAVYkdOerhwySmCUu14WAyTT/SOgkBeJMJ4yP8/FloF9utcn4jVxKZkiO/9+0wYf
	FuHeVURRJZzKHHcvJc+aVQT2Lo39MHpKCa0TTzj7zGeVoNJgTzO8YlnAzjIqOokW
	BSmgxA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56h1pe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:27:35 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ec3e192929so3191259e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225255; x=1796830055; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
        b=SGAMw0N4Nh0PAqXJctiA1jXSulGIVDfDwUTaeaGYL5c5T6/FWhwrMGmwwM3mvqtgT1
         NbsSpZf2ITfdSJDR7SldvD8OohqmnM7I5awHtJ2uvFM7oHLblDMWZEEZhfgHqu3MvFtM
         NpZeVM22A8z1YSk07HtqPg4oib5fi48E5zQSGqqy/v2/vILYeloLLV67YtZc0QQ/Y6Vi
         VXt9YmJezob6OtFAeQMZ3HpRUhrapoSIcLfudB2i/xwJYFfgnwVybIOebdqr+aehWvpA
         cYYiRRiiAPj0NBMpqj5Y0t6NJWalpY7djb44/XTokI9afeRNTBW7Jcbs/lB/2mByKxPE
         9Eng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225255; x=1796830055;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=youP5zbjJbsbXOUQ7hfgCUcC2A/sH01B/vESEyjY7j8=;
        b=DPKqpPgtomK4/gj7cMVH9H0iRudEMJnQAM5qvUf8P1J15hzQdnQfQZ331SCEiPWP4C
         awA7LjQpY9CydSdno19qS0TuJ+SfmzYZlgGAuS+eHjfCq5Tv9ZNx3DNMiIEoqVGdMmcK
         ZkN8j1gDPpU9cdam9erJ3RVxmIdrfcuA0ajvfE+/4B0AMSp8agB3bLQRjkoTYY32hQzd
         RUvrjtRMExY8A/7MYKhZlKtb3mrL6u/1+6jGB14qpBmUHApI8I52J5ha+FfA3IeCyg4o
         eWoMaeX3/YMmP+vaO9t78mWiSK1N0yiavqC1u6NsPJ384XJlyR9jhuoT+UA8kUsjhTFr
         ZCwg==
X-Gm-Message-State: APuU4Z/lrWkp34B4qNzUMtvFn7OdIRRwwp0TX/TWD/9UEJSYHIi6dV0P
	EPwk3dwgF5964FXPW8hGh0VtJJDGQZnjYcTVa9gQUoPIdQroyE3Skdc/xHoDXC10YKo6kAwr5OR
	cEgvyUnSCElYgfxPyjiedaT+5QWMTuc3t+4hLA3BC1ArNQpd0l/jxttMwhqS2waEbDi2E
X-Gm-Gg: AZFdTZcn4YIHR34WLI0T2NUzMd0C5yidkcwa1zh3B8MOHNPgjDgMi0K//msvOS3Rmrh
	/EdQ1lbi/ZY5HLNTtpSCa7XRB/pJoT5BgtxwNIZFEDeO30DPv+jbT1o7rwN33+3fEHD020pMjYE
	l6tLVLhYXR2DoJpZ/44fyCi8sgSOGFV64sTeo2yKkVd1IdOWnKxr1BgrEsT/lhyn09+j2884gW5
	4JzA+os8EwV4Vy+vbP5ARqkZnO9zj75N0tHQX2ZcyNGhIi6nd83MZnWF+iiOriDibu/0vCDR6MZ
	1e4q2FVP0svNTKPAxNpr3aPuIMMtMpCRXA5sU5pE3m3UfPd89W+RrF88vNHCbqqCumhgh+GdjBb
	Pb18RAjsQPpowHgo6OYAVaL4UdLNCY5r2jmxDwUsUz1kw2vVMET3F75MNbPIwj/6QEpNMC2T3nB
	as7NRSuBpEN/wQaDEdYoX9zE8KQ29ejmzal8wVTQ04uA7y7820EdLGsqbmtAtJ6mc=
X-Received: by 2002:a05:6123:12f:b0:5ea:c51a:37a1 with SMTP id 71dfb90a1353d-5ee8aeaa907mr25399902e0c.8.1796225254516;
        Wed, 02 Dec 2026 07:27:34 -0800 (PST)
X-Received: by 2002:a05:6123:12f:b0:5ea:c51a:37a1 with SMTP id 71dfb90a1353d-5ee8aeaa907mr25399875e0c.8.1796225254096;
        Wed, 02 Dec 2026 07:27:34 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1127158705e9.8.2026.12.02.07.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:27:32 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:27:23 +0100
Subject: [PATCH v2 2/6] dt-bindings: arm: qcom: document Seca Ride boards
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
Message-Id: <20261202-seca-base-dts-v2-2-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1401;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=85dL9joOPvox5BPvK0T09DwSiFlA+b3akGl+tkGA0ns=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEDjfnCHYftSj1bAlIfWB48V3dc/nldTVcCp1b
 T0dzgvpO6uJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxA43wAKCRAFnS7L/zaE
 w1czD/9cW7SPqUlpWV+ADwHqFocoIx7uD+pQA/a7AWhQJxK2Tc8AHluypEWK/bqo49Vb2Vdy//S
 +A48xKuprB0jklGEZYwSof2S7oDZrzQOmwBIgVn+HKR8gLtJxzYpfgX6ZF01kUNAQpLKNGxLu04
 2wHbywb4mQW+tE0vaWeSL6sMlAFh+vN6a69kraZNyDvqoi/2VJEqN2g3utlWQNmKQ248bnbIJkM
 FV2ny+HtUejZv8zf2DdkDakGAhi5JjZqgcRjjGNlbvGBGX3lKI9wKkf8W+Bznr3X0ziz3eNAVed
 VU2xyIc4aCXcRB9GjPWlLipeakEChqfHoB9k2rkfcAmqh7NH8POM8zjRETF4HswmJ1IeXSiAk96
 bmWtuiPKDD7A1bQ6PLrBoaL+xP622nBlpeDgUBeILpjzhYkcog6Ia2ZBlncRxGQvEPK7Elc9upt
 IZbiLCVTeIAI4t1M7BtxRmCxbmW6PyHJ3MqIgr+qmGkA3VEfpYf4dmA6mtRZgvo4j1L0k/tlKNI
 Uj4rw4eIVF5jCEfFg5abYVSLrkNpMvwZiIBvV4KiZa5yGsH1geAZ0Hb8xHKpmUg6nI9uS5LKSXB
 1M7zrsGWnCYL9B0Hg25pS8u4g2nQikUmFMjHmHQ2aCgbMO5YYpWc9wEzm5H2sfh7rlXJSFu9/zT
 BunuHFZt6qnrYhA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX2HCpyhGjrJUP
 iIebcVCI7PLeKvrl9nosnIVr4N1zaqlt7k2ihF0nxDUX7fLsmpCpbzjuOLOnwTWgzGubnSYeH45
 F98YM/xVB06hbHbPp2GL8DPiFCps/eeW1QIgECzYCP6kV0giuWtUVuoKX6TKPn1Xbgx2NiKv3XC
 Nuozi1OXszNyurMPZREsr4MpwV9vSSlCg11QGxMlJvu1TKh2Eft06DVL8hO4l0xqvPVYnpAukgc
 8AMAJkP35jOSVIDCt8kRJZdsdU+Y8mpENiPOTf84ip6bRy0Wi+MCf7z6k5nM0zm6jAzcj0tjIuQ
 U/8ZIbkeSnPkxhqiqii2G5vvOqkI5wicl0mU9rJqeZolDqvU+Ueh5hHTnAlSYJdprepelX/hJN4
 XNdVueEOgv3sZiqS6kDy4odJV4KFbqMqEEnYBakjEPaxQVBovlx5Dl8EU20YXGp/ZrYxHfF+dj/
 SL2NfEkoVjc9WE79/wA==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1038e7 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=6rEN0lm8o5hhoSTNVrsA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: m0Is5gTeXx0yAcU2rU7v-ef4mybYz3ws
X-Proofpoint-ORIG-GUID: m0Is5gTeXx0yAcU2rU7v-ef4mybYz3ws
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX/0d9Yzf/D6Bc
 X2EQBFpMEyjfRLo5XbeilzHOnN+RR0qnD5fprO5v+i78XwqyegYwpowbvnTyK/MxXeGwzqcu+pA
 SlpK6rCBTBzrNRgNVQsiIMvWaTV+lng=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
Document its two Ride reference boards:

 - Seca Ride, built on the SecaAU GearVM variant of the SoC, where
   platform resources are managed by firmware through SCMI. Its
   compatible therefore uses the "secaau" prefix.
 - Seca Ride Embedded, where the operating system controls the same
   resources directly.

Both use "qcom,seca" as the SoC fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870cd949e988d21c22769414f1e90c8b..ba83779814e08dc0292e0f4de014b19df1bf85a9 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1091,6 +1091,12 @@ properties:
               - qcom,sdx75-idp
           - const: qcom,sdx75
 
+      - items:
+          - enum:
+              - qcom,seca-ride-embedded
+              - qcom,secaau-ride
+          - const: qcom,seca
+
       - items:
           - enum:
               - oneplus,billie2

-- 
2.47.3

