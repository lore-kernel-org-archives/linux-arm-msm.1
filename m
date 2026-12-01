Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140085;
	b=ppTV14fX+k7tmB2QjRmtJaWMp2uPigAyio1n4gpAVgFp698TgEGO3IHeneK5gEUpmCa2
	 g9f6nINGw9CYCPu4nyy0RE+BFBTg+totHZ2NvAWh00UvgvoNRLRPU61juA45VPnGCjX3z
	 JPaIXE+JzRVi/DSxlV0qcOYQ/2aE2cz+Z9/Q8NtzRQnod4TLE9k0evZgSG5M3IfFla+eI
	 FW0njBzD6bo2K0QpoWE+RdIE1/87zFn7ZBppojXiCvWX/8rtRCqT7RV5wVnV2XpDFrGNA
	 4rUSXU8CrRXD5pNN6QBfh/hScRoAymmelMk+7asbuZmMMxoRenWznviseVYJ8nLPy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=;
	b=Hyt/OwAPRImf/hunnNp3xzwQ18Il60lKGMPZxBKUf209L6RYJVDQAs6/qZewK4pEY94k
	 985vKUN2xHNIfLmNkhHdU9pZp/SJvFKh3PlUXyhffOOg/7XXktkJgEaNdImKwa6Gt3uwn
	 pGw2pv3TWYnf5lzViL2wHIDJ+/qgPYAfx2lkL3GDqY6J9l3CynWbfYfMKrgf9QVguJK4V
	 THteqJT1XIp7laxegcOvjLuLaQgtL04QLFfoRCneKRGGizC9nbRVPvCHeFXD157krC7Z/
	 IBeVZ2hru2aUxyRmeLl6IxU9UiAfVmf8TzvY1z9BkNCa0kMjzHFk5HrdQSrZzTdOxgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUiv82RC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XCem/8bE";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB633606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB633606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AUiv82RC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCem/8bE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78JX2749490
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:48:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=; b=AUiv82RCILTFqyt5
	+8lBcSPA35Xp8/byT+w6vBJqCv2x+/DoV6dSQd1s740FZ3wlkcE5KInd6zaibKQ5
	KnLhhMo1x1WxNvMUviD6u0uXiMFGR+6drJCG3m90NY2oDYaBIJsIm5S3Ls31RkW/
	30qoK979QFlElyxpd82boQeWMLzj7BZA8687Adg6nQlfVjdwpFvlzAz9g46rPLFk
	2frWR+7CaoF0aUFSHVwr+4grL+JuSzvK3cP7QGggDhUqI7dNpI3TyOia3WhZak4J
	8TmlKrH1hfz3uhl546qJAmvGHP80noGuklGMTylTlS8HKcMNNrbpDgeLU0Shhff4
	2sQHFA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33gx7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:48:03 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92125ff2d08so139205006d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140083; x=1796744883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=;
        b=XCem/8bEHRVw81cfkhkQE6lh6xrBQfPzwJmZGaRGjEJC6PGSTDMpGlBvXOJOEJ4rdZ
         91Zd+vNjhY2WO5CcWNRp5/+VeV44rOd+PSOjsEDh338V0dxX1IQQRqczVdpTYWoJ3CZI
         P6tle/dyxOZX4gKFM/9fnj/0yXOdDITkvwjkGUYXRRH7qJ8Vc1nuSkQ+F1CT4Xg6GlEE
         3D0k8GVfQPuLAhhOASb6LJ4dtZF1ggbQpMxGRLj9LkLrBzlxvOYfD+ds1NtLykQ3CJtK
         HiRsbRLjqXoETTU5wbXTZSwj7TyPI7EBWR4nVxGGIkmG4TAQK0/gCZwAyxftAqo5KiLs
         /oPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140083; x=1796744883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5w6d7epxtGUdKFy5g1Nnwg++LCFp5f2hbxLarrTEObQ=;
        b=TZCWS6HwZIEA8DRO5hfPuSZDjXl37bvqkDXVwqIFIAAAYC/mZQK+IY3PDqMGSj+Onu
         yQNwGdy4dhwYgZq8CVtWSiHaH4nV1y2BMmOQNpo4ZLbOLjg6Y7qQjnTDNHG+Coj4X5qo
         XjkqfM31qJ4HMnouN+HbNvjaoCU+PfVaOHULjHs/rnIKxelU5Bwnx9fgWyBsI9Qe1kuK
         qksX06rSnfxTgcrE/uSFZxYnItKi+TtmPJkCznKh/scFKYYsd7r1Aya+Ekn+d/NimHeO
         WFolyA611cLjLB73NF40N5Y6CuF6XM7L2ecBAxsmoCFAVpdQfVuI+IYMkRepZ6Y91ut3
         7C7g==
X-Gm-Message-State: APuU4Z/keVITvDvrsrg7t+PkV/vC1mqjMFpU10BqUEBIg/2wWSaSRRfo
	UsWdWhpisztBL9vAy8qvLVYByKkzDjZ2BSkE8BcSxKAzy6SdL/oFVfYukLGH5pmL4rZflve+avi
	fhUJFJ3wIit+BZI48gQUZliuzqRY4HqKqwQavLPZ44hCT2yq1gMCBQsPiEEKlfIuS+aFF
X-Gm-Gg: AZFdTZeOMKdEmDb1B1rd3iTwiQmsFftdAXiHgtJlVYuOvLlebgTneZTWL67ZjJA1r+I
	TDpMg3q1DkPoqrPvGzOXhLzs7+qWSZyzlXtnBZmXpqcYUF/u8Y42IUF+W5ZnJ3EgcCNXMIwFrhl
	m695D6bpr5Lq+ROFEib3thAVgEDsDe5Ee5iTmwWqqoRo2w6bbfsD/6100/yPny+rmuGzSiDqC1x
	vQ/Y1a1A5uvf32KOgG/N9rg9MtqBCYCx4P+uLxxVFScQehOaSszqu1e6lic5ZNeul2m0t1sqzwi
	8DodY2Hz+PvUq+7I8gHtCWcpvCmiNfVdwo2zOSF3J1s7gmwfGd5Yesi/SKn2deYF+lHRJQNJfqO
	tVJyUIFTd6PC9Texxf6wUUiKJ6aTZ6xQLiINbtv2IGOL+V1PL8K3UwPxXlKpLUTNg6nln2vejRJ
	QpKOxFTmnwK3muDZqJVqE0P5Jt0W4MRf7bl6jhw5pPQRZPfjSFaKIeCbz5Ly1TRzs=
X-Received: by 2002:a05:620a:5395:20b0:94a:86a:4976 with SMTP id af79cd13be357-94a086a4eafmr2778318485a.15.1796140083075;
        Tue, 01 Dec 2026 07:48:03 -0800 (PST)
X-Received: by 2002:a05:620a:5395:20b0:94a:86a:4976 with SMTP id af79cd13be357-94a086a4eafmr2778315585a.15.1796140082638;
        Tue, 01 Dec 2026 07:48:02 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:01 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:53 +0100
Subject: [PATCH 3/7] dt-bindings: pinctrl: qcom,ipq6018: fix the pins
 pattern range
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-3-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1270;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=fleV5yzom+MBNe1IC6Tu+yYZpZXTO7eqri5eZkFZHtI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqmxY8ru8GiZNRczpPWWymKatTD0WEIBknD
 ftOcGsjRS2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 wxxwEACqTno1qUC3uL0fKNvrsYlHj72Js9+W55FYYTYGrwyDV+WmqcUXEoYEEHvNXLeTPu7Ze1K
 u+7J6HE4HbAWd2vqnt2Wzg2BBwXmsxycn2dM4ctVydIG3tbVaub0mG/HIvW3fdFc/5xwtDRPH6T
 +b5qPR2nFWFcUdDPcmct8TYi90QrAcOy+W75z/vcmDDSBwjmCQSXsX3YIgsg//o0MoGtW4hOpix
 hvB84e9lbzysb1r4kvk6e0x5X5+mT6fYaFd7/pPUJ+qhanntH2uxsDowQJisEMXmm1h3jffDo5Q
 xGZ4x5vmoNXUG5L93WbCCeFZcZT5kJpso1WoxTaDY3xt8NdZBiIgAZQVvjciBe62J0XWXxiYajT
 59qMd7b2pCSo+5dF3xSITdnDeTbPKIGDhbtIO0yid0V+rdd9YAXGh5AWUcoQWs9pt8WGU88R4fm
 Wy1ZIAxmw519BVoCgJ7znMxMMV4DxcKr0gt3EaXxb+wVLEo5F2hkBHv4wfhHFvXsfWw4dx84TaV
 NdXLCg6HPh9ogTKWhKlLiUvDzwg4zx7QSbNM8QoT6NFe1PG8VQrgkd7eMUQKjKP/lE9kW+26/t4
 CaJEdN1Lnp9EMhCFsU7hSfV6WSyt/hpXqeoeIciYNJ4bOPiP28yDAqcNStibts7/LkklNIFj/EB
 HeSdbfaHPEq2mEg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: MB3ojhwoDfOOh9O93KViKoJOyVQBtezF
X-Proofpoint-GUID: MB3ojhwoDfOOh9O93KViKoJOyVQBtezF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX733TLaQG2DFQ
 eAGh84qsWnXeh5f/ZhSVyTBewo5Ms1VupG+0brYin7rpa2YcSIayp9vqxtTe7NvgwPV5cMLognr
 qRQ7GHjBIvDHiL+UeglCi5/vHZ8KBzgKO63I2DeIthcD6+3PrQxrDzArd17y4x1nXyH1FDFsA/F
 74qmg3oYg7pyKD4E+zotpOVegCDOshWY1S2/dAE2W1MkC/EDYYCDNMlgn8R1OiT+R0w6dhDxv4g
 me+NYzgCc98BDw0hKi7hriE3Ck+ccKZ45ODTvQTd7XLBE08m5whckVgOCvqPIJKEXNN6mW3E5eD
 l4pmFxNuk5VDAhGTjbqorLXHZbD6sjbbkjJ5GlK9JdAe3SnhXo4pPsNKsVOf9rTu5Q4onRhi2Tb
 zT3vwNWSyt7OPIknodJbJg+3ta2D6KGC48IkmnPOK3JW8Lr2RZkTwET/36L+lP9kRT0ZCewYEL/
 BWapm92EiMLll3WRWrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX19f/vkgool4x
 9O1BUR/+hJEVotU0zM7JpRVe2b+ynDbW/ka9bP1ijEu5Vfi3Vqu6tjOwewuzFCiOThnOexynl/P
 37q4UHr41YlwbQBZhGfW0Mlr7w+VcM0=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eec33 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=o2qMhbdVWYtz9XFdK_EA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The IPQ6018 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.

Make the pattern match gpio0 to gpio79.

Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
index ed00fbaec11b05760dbe4885884066de78c85d07..79a239098623112ec7324c618f21703777c1caa1 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
@@ -46,7 +46,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio([1-9]|[1-7][0-9]|80)$"
+            - pattern: "^gpio([0-9]|[1-7][0-9])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc2_clk, sdc2_cmd,
                       sdc2_data, qdsd_cmd, qdsd_data0, qdsd_data1, qdsd_data2,
                       qdsd_data3 ]

-- 
2.47.3

