Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140092;
	b=RbZHRjT6+rcVOASIpTPq3JZL/H3zZvpiZHCUDjXof28Rmwb/ffUDKv3y8rjHsxxC6Jap
	 NFJkQgl0N9CO9refGJ7sAnETj4WiYRKgCFKH+w+61TGebEgPBh8F+ofywRfmU8c3p4GKB
	 uLeAFnoPMYHR7cg7DYlq+WE1RzGvkMQBA/i+wbbxFTEZy1RFCwo6BFtVpY/Vp3wRiAA97
	 fSGsKyi1M6WQHNdwua9ynmOAzMiNuWSR9XGXbiBf11hw/Q85Ismv/GbbKRCXEynGl1WRu
	 qj4QbLPTuhv9MuveKapHvDJ/J74YHz6FzoXIwHm2BzRlwZcLIW2C1CiiUeeCjdpDG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
	b=B8b3jKJqVsW9JK/bkYIh/oK2Gh5/lKaPM0tljp9Xw8OMZ7bCVoaJ1dFPXsBiQQ/g6TuN
	 usVnaUWWQBsiXOwm2z1rIJ2M+c5W+vSlOulDTI0dkYXO5fJc0bA6esWeGHJu1/7q3Ga0E
	 8uJdU0xwmgQJyUEtocEHE8tD1SfpgGFwqRUPaSPhu2NRV8XTmkdfjX+R5p20ur3c7XauH
	 5dStpf6aMaBkiLyZKf3xzIKbK6ZNZOMBqzJR19MhWGWP78n184O1c9jB/q64VPi3JgdUJ
	 XTY2hvAvNl3O4B206wn7e933+sVsrXtipq8h4Z8dY1JLjv25+bml/pOVxusfPzDjbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyKU0axm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B305goIs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9BE606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9BE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QyKU0axm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B305goIs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6eB02347291
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=; b=QyKU0axm/izqkqn8
	ywux8aqDzf+DJcMxLlXt24W9Rr+St5PwlRM2+7XTOFhNAVhdq6FX66L/w4hHshGs
	zmX+iCjw0l2WrvpvK/3eHCZmL0eCWDXog+wwujjORqIdxK50N5l57ZlBNaGMWWee
	ytjuraWHLZntob/vUTouJrepCTysSI+cRuW/qZ9U2Ot8LHdUe3jFzFSLwlpyF4Yo
	2dCH3kkgmICfjKsYrLy22L/vbLaID4NyjV0JzJgvfrPSsw5ccoZIVz8cOr9YRKP3
	Hk64mGM9/Qt0apUVvZdL2b03IUpiz/MG7jegcBMtf8bjCNnXaclgcAdm/nplCDxt
	I+mlbA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj6qp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:48:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so402680885a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140090; x=1796744890; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
        b=B305goIspqxjMr2pHSIA37E8gCo0i6SWLJAlxi+luEPl7QjMErm53Gsoxn3IxdkJCY
         MhwxZPk5RjKx6gOFDsjOhsynU00JTAE+phAi8nBfms9HaRhav5MAuPM2LXrS79CDSJfH
         LNXTUMM/IFZxiMIePR1Dq0DRO8MLpXPig0gX5gMnk63wrUfcX5cWXHWvhs8cK/aFYxt7
         kgtDDiS7d8gOuE4QmXqv5syjcjatPVjiDdwZECrOG3v+I/QVfn4tYzQwK1PI6wQa5rdK
         epcQncfcWj0c2u9qCcgPkVYW07DZKYoVZmnbYBOmeo39gZZcpoLPB17J8V3GMtiEztmA
         oMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140090; x=1796744890;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGuN2q3tHX7IXoYlB7xfNGeaZ4WE5vNjyKGIrDfQeY4=;
        b=GGfpPsAg63Bsdm5QIckR2SK4ZenaBESB4TfZDL+4pweZxTtpmj1lUYTSF25dWukPx4
         Qqeo2Qo+kB1dtuKmaPTHzYUBDmba4gc3WGGPS0EWXQX1P3B8ehfJ9LMC9MH6BkPJ78BY
         CU9YLyWNI5yq2UvAWbePjIr0rU9oO3F1OGl+Dt4z07PV7px/1Da87ACaqXuk0gDntd4l
         ym2Vvu42QLkVTgEIAWmVp/fw9Xu+0VjxiUcRfWbEPxYsU5/0PeIuH5xK3smQykI5LKeR
         jTcpiL70N4okW6a3//db+4D+goaX+ZZXEfJak9e4j2/UfbCu3qJQ9YYLZQQ9a5kSfafK
         fBlA==
X-Gm-Message-State: APuU4Z9CM3CA8f0CCY2AZOER3NDmarxIA1/Tjz0q4KxKn5dYkRHTm7Nm
	8zUq+b+zcf2wR3bLw1BHSBDVOX7CwF5O8pZFeTFy46gV8BV800eduWalZOzoDyciUrJ7va52+Y6
	bKKnUGlmjOWq/JvuS8je+RW3SPdaalv954hILLjOg2x/aFXFtZk/3qUMEzJ4LYwz+lXi2mb4qSi
	Nc
X-Gm-Gg: AZFdTZc/kZEqTavobi99EOtjaEMdgVEJgF4jsx2YwiPs9OHdh9cw5pcpZZrpV4cksit
	WxQLWzkxLriXrh6qBSrOScHhS9VnGnKP2I5q24ubEsqhJYRXBtHeFUMkib2sPzreEi569KBvN2x
	27KS3jEpYEGjbNuJTpa3+pOKjkp5eIknp9OIDa2u5H8fHy5icfG/0DwOeCUxAYwhPq2pGFSf7Ri
	LwK7MkJEii77qRcvQFnQJeUcRmd+xF+j+2YUF6abvFGMEI+kdfhtQX9voiNrOf5V2SCsyPWFTJv
	tcG17GnIjNyjDa/01roCsmA1oaG3hatMjuZRzmHJayex1qbqdqvO8L9f0Erce/SNAIXV0H/rl71
	mJrEa/FjPvUBIdlkl/OymYaDO/2rqQO96U3NWC6ApA2YJ/ZhK0gZknlNCtIxh0K6Gval4mXI6fh
	BudnebKVhsGuMB+YsmVdFzUwca1vUGqp7UoRVH6ZrE3h9JAGpWq6VQVwrNAPMckXA=
X-Received: by 2002:a05:620a:4551:b0:93c:2c0e:7ac with SMTP id af79cd13be357-949bab3e8demr6533791585a.53.1796140089789;
        Tue, 01 Dec 2026 07:48:09 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:93c:2c0e:7ac with SMTP id af79cd13be357-949bab3e8demr6533783085a.53.1796140089157;
        Tue, 01 Dec 2026 07:48:09 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:08 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:56 +0100
Subject: [PATCH 6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the
 pins pattern range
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1196;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=McARMgPn+CMdqjfGnsd1SxM20iwgMetAGR3f1sMYjlQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqCM1x/pqMIkcePUFC61EKRTNuNo0+9HEQT
 9/8+XVpoCiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 wxsQEACoxfd5nDaxnsrxUoCxfRZxfblYKi5T/NoJXFavqRRMEu45HhiPvJ3kt1p3MiEa4/lE3eq
 t1KgkPZNK3u4WZTVEKIMpeRaECuk4AzPZQrVh1G5dzbwXEaAup+EFRyG7w0yDmZMd7dWIUgbhMV
 LcoOQb3oALcHlDOfitpOcdS3bbZNKwJTf/sivjy+OpwXfCF2Vbf7UiuSuiHsTvnQX/ZYdBETk7C
 HizrLktMHkBxfB+mqMdWahRS54GylmzBxwZZESFOB0f01fpRvS8loacUCfnK1+ZP3l9tB35eqgK
 xOSCglY9DoYYmF7Y/w22SFf/ZZ0xKRzp2WuxK+c0vX6kIE5wd5dJ+X4kIH31SL+tY3JDFo1ihRh
 xrVqkt6M+QMOCbj1xZwkBNOWkBR9BlcXJUANGO10t9/xXXetPxxMntahNbpfSevggRROJvVig/f
 w6nE7ZdueSfRc4e+/o7T7E7qqYMKF3dUgwizVvOG9F9H9TU3RirfIm1y27FhsHcWh7WZF5A+SM+
 cW176lpkFmdQx4g1BNI87ViTrl+DQcQsm4S5irwQVn6tOoz3aAcrGB4QKqidNXDhzFEe8hmRYQE
 8ghAj/zzT943cTqBX4RiGuMJoEtDpd+Id+i+x+qWTis0lI+g3noAzqtX93vBk8QjTbCQpz/LP/A
 rxhKUeVEbHm7SUA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: uBpT21nxMmKe7X0T_ICKZXhZU85yDopZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX9nI+2jywLx3k
 gj9lfSTKOuA6riSLrReKRvI2crLZBEqdomnRSaVKqNkQT88a3Kn2nA7J3Dro/3jMN7BIRx2Lqzo
 nFcnSfSrfQTpovXHyTNxHZLuonzZtqyB2uFBeWypX991yJ+HgXXWzB9aiEsWpNN4LMPspHhUzh+
 +CF30CUWLf+1E+0x7Xa0IZ/Gzgs3MF/mR3SS6BS3Ox6/np+7/UDn4DQ8hwGGW8WvCMSadbcItjM
 suhmX64jzYZiujntsXFCLK5zK6RktjfM95vx8T3pYaCPrbszPfcMyrmcj+k6IGZdJH8sOovvvjg
 ztPjITsdVjB0kPGSyWnNaN+H2/wiP/QDetafVh+prxHwpJLL+mwLvgr6E5IvvAO4UY6KzsSwWKd
 /r5aHM7uMe/NaErEhmpfHU87iu3QKoAQdUwmCD18FD37rgucvZJOCFkL1ZvseBZo1IniuxHquPS
 T4z4yS1y+kRQASFJCNA==
X-Proofpoint-ORIG-GUID: uBpT21nxMmKe7X0T_ICKZXhZU85yDopZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX2VTUkaDiwCgz
 IBVF8U84zziQvbnf5gci+BeTFqtO3XRDSEO5tTx33vG3D9UfzRxV2JFKmfs2BOWQGgEHCtR2Xdd
 lgd02Utl7MSvvFBIPdQ55V/+AVxQE08=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0eec3b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=PSwo8QXYT7NYMRtLNokA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The SM8350 LPASS LPI has 15 GPIOs but the pins pattern accepts gpio0 to
gpio22. Limit the pattern to gpio14.

Fixes: 2b4e7a87276e ("dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: add SM8350 LPASS TLMM")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
index 46aec0713775e8132c7bc8f3a5003ef927cd35e9..3795d966c5b2d7888910475ac9f5f91204ce17f8 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml
@@ -57,7 +57,7 @@ $defs:
           List of gpio pins affected by the properties specified in this
           subnode.
         items:
-          pattern: "^gpio([0-9]|1[0-9]|2[0-2])$"
+          pattern: "^gpio([0-9]|1[0-4])$"
 
       function:
         enum: [ dmic1_clk, dmic1_data, dmic2_clk, dmic2_data, dmic3_clk,

-- 
2.47.3

