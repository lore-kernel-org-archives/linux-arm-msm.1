Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263030;
	b=lIvB2qQVL+rELrm64f0O3L45hUHYjrFD31aYT74JUyijQiJZ1dELK0iVAxeahykPspMb
	 Kf7jN2P2Gxz29VF6AtQW3ixQia0QBcd8gi0kjupzAuDRPIPaakLKpVSxjk1ubKVYQanyH
	 Qfv+O/XkMHBJP134MJB2I+Y7M3cn07eFIlNTuvZO6u4NuoxjcFQs+haOkaivxglb6NpSR
	 gYI1XIhWBzPf1/0CxIDM5QZekt19wFHgdlHIaK+vCA5UZzlE2i1YWT7Erd7Ihpaf9+a2l
	 Pnxeqdc0KvVOkUvUzWzn0jtouzmsYPul5atiMBMoYH8PlBqBIxidscY5yO/pI7niseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263030;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
	b=IXVOYuYAqblH2euaztOFjZyOa13JsF12RW9pF6l067xEzvMDIajyoeG51g2QJLOi+sBB
	 Ucsiwd3xV+l+2VL6Br3x0gthaQ7u9VWKUX8fT9T7oBXK2y9ImZXT4S8qjqaHLcdZTdMwz
	 SncwSe/b48aPehOfyMuM1LdGqJb7gLh+qHQUSCxbDecr+tT9P1DOSegueP4dSRMrhgEkh
	 x2i+qpZnVdpYVJDI3HspAl702s/6sxk85oki4XYuq/nkrcTCnT9GzpsB8ytTmB8cJzWhA
	 x0tnaWejiJ14cfIs27E0iW8FpuqwPM4zmjVw90xBhMo80CExWn8wJzFuHSotVayX3Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VJ/0EMvE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dii+LZ4N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D807A606A338
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D807A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJ/0EMvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dii+LZ4N
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrOc3671813
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=; b=VJ/0EMvE2LAjbexx
	C7d8SbzEYG9IXsd/YobsnHdeliXoX3pZDFwT5eVoKOtKnHeih3Kb9bCN6J8nP1Hc
	RbNIAUdGp4gWe8N3+pIX7vdjfn6PakkB49kwqhiI4XwCaN0knodvsmYBdrQHH0rW
	rTCKt80CJJDKdtQnCzlPSz42DhRnLjKRzdetG0aXS/XFDp76hdbHYFwe7bGVOVpG
	UJAPwIkVcybJqVowXDBPxwPIzJxYCusegJrf76wURn7zBRR3wx/Ku48vP8qT5NJC
	t1vioSscqglUzMHuDBUz5Hz2dbytBM2GaBlNw+UBk5szzi2X0umDjEN5og6yflm6
	pzhjNg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks3wk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc3a482af7so2886162137.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263028; x=1797867828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
        b=dii+LZ4NOIr/KlfBr9ZzXyq+S3W0GGgcad8D+vRejsf4dmj1yVvXp6KvGc5a8Om4es
         zS3HMixIxfyh5ob4IkS4TJvBKNwcE+QqAO1FiiHroTKWb2OwM+zvss+XODGYC0XuJS2a
         5LwO+4s4vXx9P0Wl9TAESTpmESSwKHsbIrl/KHcqp+QBHaTVM18GllHoezZGETfuyzyS
         R/llvpKP9AGffEbEOx//0GMsuDhrKdXOBlx/8ug4kvNG0ZCqfN+eWwu8pK8Ni5BN5sMY
         HY/K3U+46yxupmDoyM7XGgOwcZtYDVzKVZcINd6GE8+xRKuJixafneNZCXhZkh5/H1c2
         6Vww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263028; x=1797867828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=falBSmAXMAgp2b+BQY1I5R0qLtZcN/u7+Z4Dv8uzdjs=;
        b=yCs14/n+mlMLmcu9LoZpuYXwmSfUObiZx0jbdtECTawBppT17Ek35SfRPggJEDweCp
         EkMGxz2h5Eu/aKEP98ru1y2s9iTfGTz8+wtHkNJu6O3wvuQPhEgT5+L6O9JYEISngXS5
         cMjgA5HosMua0JJHJGXEc69Jy39Gz2x/838TNeXRQUPcWfqbqgFh9kmHVca6tNqguAsi
         CyvSYsdpVNa16HxLBrekuqhFlg3B0XiSYEMPB4xxA44RLiiwsA6KhU9QLPzUnTXytw6w
         8b/3QeJdl82bpTAXiUY1b2jntpWehhp+GsBo+l5b4Mr2AXLMCpOjHike2P7HqLwwOY1S
         dA5w==
X-Forwarded-Encrypted: i=1; AL+hErGYk+icDswTWrE9quMs6hLLLuAbqzZaoi4H7nHPlHCKNVHhS8QfSgvp2Sl0U+ehIz/bfZxoi7oWTmmacbKB@vger.kernel.org
X-Gm-Message-State: AB4q+uFrOJFAWH0b9B9esLtPel9pF88PoTr2TkEjJoao5J8w8ZaTtkhx
	alVIT3ptR563HPBBWLatkdVM61Nn4OFlKsXk0FLlpZSXxWUgwcSKz4vTmdq0lWyZfKg6Iec9qX+
	VYwrhWp9tcXOyQRA2t8j4Dt/AOmaQm/uysg5G9N0fN8wrKJSKmgbnmMgL4gjfQh1kLLTZ
X-Gm-Gg: AZFdTZdRtm1V1LQ1wyond2gEvB1r5lnmDh7/4/PIz8gl/BxOIY2Ijvs78/LxrS8tPe9
	+dBNsufcxhPDq6Z1V3nakW82dbWLIDHO5Ah+na10M29HzN3/ncID8lWgTh4ujqDlIY6RGjFii2P
	b/00iZ7W7BZS0cQRYKpBJjPjQAFeY+D79iua1DWvVj8KGRe5dXWMahNRsXKdNLTNLBagt0qKuVT
	n2xy68LUAJaIVse9WCfgcx4yxabbACuU07BWptx1pSAbNJn7pAHqWN0O4NInO5DV4desVTa2SNh
	FSX+fZ5Z+YXeN4bSwjn2qPDLH/by5Jva99Wm9KTTegywrgXDxZUDJVo4vjcOk4y7GiwZprq5rEb
	PGIex5uJ8Q67L0qZjJkI6RXBlscLYHBOCLQ2kaNrafkAxv8/ZDvUBXTucvuFGfFxywjfX8/wScn
	EZKe4jdBq6JDOPeazOL2C0iPY2JLax+XGWDmK05kxBCrCB2pwaKbBKU75OyCwTBaUMR36wFOfuO
	g==
X-Received: by 2002:a05:6102:8098:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db8dc56eb3mr3478859137.3.1797263028149;
        Mon, 14 Dec 2026 07:43:48 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db8dc56eb3mr3478843137.3.1797263027697;
        Mon, 14 Dec 2026 07:43:47 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:46 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:43:40 +0100
Subject: [PATCH 2/2] dt-bindings: usb: qcom,snps-dwc3: document the Seca
 DWC3 controller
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
Message-Id: <20261214-seca-usb-v1-2-f96855d06256@oss.qualcomm.com>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1440;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=DPU80/DciFup0KKvW4IevC+CdlQdQTiwCxKF20we9b8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tRvObfS0aJihukByc6GgckS4gP1pfZyrNs
 8jrk2H+1NqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 w0pGD/9+5K6JTDcR1sKvefwpFbGMQj8YySBY5oijDA7kJUptuCsiPrxFrAJYygsyOHMRGRkVZae
 Lnl7IL+R8TXwH2EvXa/RV5lmmdm4FZ/+debAvrdBEtdBwKjwEvzZ+fGlgWPqLH7RGaIaOR6nijk
 lyFs0C1j/pmVl9dhAoeigpVw+pnd43GbrykZoevXdHVZvDa+U3wIl3oqSP5NU8/1S52ZBx8ZgRt
 W52KwsJx42tMi8JPvKCKvthfSuFH3Lu1z6g43Lm1gEIFTwOaHUj6PqW3iiNlxq2PDQmzCLTLmm0
 64mM+LkWxqnjjRYDuxWbVwbiP6FDCv+344yzDYBFSg8xq3bG7ccbewR1FB6cun4nLxMfUthGOZo
 6Ztdx0o2QbyK/xUV7MyoNv0vl3i1QaniXGicW2SX1uCO/A6SYpA3zgfVQoZ/b5QCUDICtpYDLbH
 a+q/5EPq7q3GE15sUjB2cA9CM6Ltc3zhvAOsQ5KXKzsUeXD0384IUF+75R3tyqh+2vGUiz10TL5
 UujSpODVV5vjMLvw8qm86OIDM0Y6Y7KUi3Jto9LZDbxw2x8byUA5Y5AHzd4bq+tnHp4cLXlq4qh
 3St3hIb4dR86selc7BYqw+YK6ygOhAZFggeyN5eNF1tV7tb0XwskeMul1BN07lzOINQBsUjvRJ4
 Zh0MlKdXP9F9oNQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX8nj5UUd0kLrD
 Je9rs6JlOzDQ01pVxe1cMNZvVHeNeioxcN4zfKkoJFg+bcWtO9ZBopQFZ5t6CkOy7VVmBXPbCMI
 gYYD7d2I+2tt2oY7vNgcD1aivusc+OJ/8oX5LKVOG0u2IxNHFYaI4Ho3bPCn8v5kclRUJyobQJj
 J9HhrRXuE2HDdI5SxQmG0YRyqauxWrcrrJ6XWt0NSAKM5Mw1a5sv/2zAoMjnQbMYFh6TU5mnQJv
 jRPGkjJXLKhyxW6JaueItpUVhaII/D5EPuyVWoSubg8SCMacw/SMfouE63dZaslNUAJ3KSCzM5Q
 kKOH1qE9o1R3aKc5JkcnHJnpmUthKGoV62S4Kpe9+x49OZ9Sr0hz5IjO+FduCDUvtvspz52JnQS
 sKo1kN8K8Ywxf0Yxmrg/y97dRorZGdunR9zlZvhvkpZA07ejui5cLQ/WZedmlf/qA/Vv4QFwtOp
 un1/Mu3aMpVwQ/oQ+Jw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200eb4 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=icNAK8_sYGy6pKULCqkA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: G3x2fDRmtS8_dEFN_7xoqNlKKm5f-yjY
X-Proofpoint-ORIG-GUID: G3x2fDRmtS8_dEFN_7xoqNlKKm5f-yjY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9FZoqum2Mnxk
 BV80hQAR+6zCaVrCAq+IxoqY5ot7Mh486AIbCsvVw0YuSOG6BipC+Jo1LbpbM5HmCQ5Jiozs1TB
 WHJX/AEmFKTJgAmYpAAxECAitevEzwY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Document the DWC3 USB controller on Qualcomm Seca. It's compatible with
the one on Nord.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c58548d2bdc5761d804abb41c7fe240c..895c409d65d3ba73c84d84e865491cb001cdf591 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -66,6 +66,7 @@ properties:
           - qcom,sdx55-dwc3
           - qcom,sdx65-dwc3
           - qcom,sdx75-dwc3
+          - qcom,seca-dwc3
           - qcom,shikra-dwc3
           - qcom,sm4250-dwc3
           - qcom,sm6115-dwc3
@@ -372,6 +373,7 @@ allOf:
               - qcom,sar2130p-dwc3
               - qcom,sc8180x-dwc3
               - qcom,sc8180x-dwc3-mp
+              - qcom,seca-dwc3
               - qcom,sm4250-dwc3
               - qcom,sm6115-dwc3
               - qcom,sm6125-dwc3
@@ -592,6 +594,7 @@ allOf:
               - qcom,sdx55-dwc3
               - qcom,sdx65-dwc3
               - qcom,sdx75-dwc3
+              - qcom,seca-dwc3
               - qcom,shikra-dwc3
               - qcom,sm6350-dwc3
               - qcom,sm6375-dwc3

-- 
2.47.3

