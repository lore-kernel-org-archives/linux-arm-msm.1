Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711883;
	b=opdV7V0aKmjvw8sMe2Smzg2GARYbybWL3G8lqB3+zvCJctaGusufCjUsUY5f5pK4JL8H
	 CE8R+e94Q/RjFdoirVBqBC+AKYiwX2nTZMfVgWRRAVSEYACStlTIBsFPM5VWhnsku69qT
	 3AWm8tOr7s6rXaolMi4gZF+avbYQgsAK8dxTNkiih0qLRujyDRAgo//E8hboWnTtpv62r
	 i4YBrPXN8TBjbQu/wWz9k0PUG6TKyClM+w83EEOWBToTf/4QA5f0I+os0WK2LZZKqSbmv
	 zBShPYa2R92nkT6dl3WUgiY0CRTgp0WD0ntg22l090MlAI2P2kY8xN3rjTj3LRAiFig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
	b=mjyfZQa4INo8/Nv9wgUno7VNUrgHl+tLQNR6EzienVWPz7W8k8rTSFSi6TOZU13Gf9PR
	 bRdPnVAEbMg1YADf9EpBRLzJc+XCZ4A1LIAR+amYkyhj0+6yVD91IOrD0wei87VwkHh+4
	 rLZWBs4OIxCa0b4GnPEQFTpGlKHDp5r+AbAMsITZHce/jtwfpACGJtZlaeYjg1TUurwDP
	 xTxMsQMcYx7StPLeoxglQ6WUqj1pbHnh7ospCku1bK57L9288Zz0XjSPoL9mrVvm8WxXn
	 edqdOsovRkOxF2NxIBnERSvKlQjV8oi6bGuq/AXO5vIsEwqJazJrxW8PtqwunTizvGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXOc5PE9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ4aU0Cl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80764606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80764606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eXOc5PE9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ4aU0Cl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VFR5777065
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=; b=eXOc5PE9crM24ZHw
	pyd/q18A8x/wDmG+Qizh67BjCfFoh26lIYLmwpLSNdfhFO0IXCOLZJFPfPYXHM7g
	aRPsxwaqO2QCIEgzjebTpZ8lYM1mi5I8DCR/kornOkl3W0Erqo1E3T2HtvPPwU8a
	9RSm/t5tRxP2qyDAa62mIAT6jWjNpqiP9R5NaJdcAcp5ShZPsS+GYDCMP13bM5Bb
	hj4VP0mWJKRPusHG4ip5pwy4fBO4gA0jQsuH3nhRmADkIY2K3H4McQEzVuBVpgvz
	vgFIkGTbQCftOLJxN1pnTc8b43oQV+GayZNiHpD9YkzuzT8VfTd/r60isbCFij69
	3rcLog==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa44f03-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:11:21 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so7649445a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 02:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798711880; x=1799316680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
        b=HQ4aU0ClIGywoSZqwUOkDVumRJ3ZXCyaCHu91XrNPIfnTxHnMMYcOApqoKH39wrtF/
         8ic7jEoNbAeGVka+3gVkgZXKcQq526V5gEZNGECllUQ7K9wDpL9fZIQPQKrut9/Dpxr8
         BQBIKaR0iwAlTM2gjOcq7t1jg50JYwzCfZxAQLd3YvTdsPueDfaa2dBe6nF7JJGO+Igw
         hZP92PJnCoh58sxky5/7DqJBNaDEDKlkdWzKUrXj+kkaUhFhq8K6cJxrVcpL5YsgTZyP
         oU0mZWjzXnzhO4zCZTGrXYRXmkaciJmAGFdAWaZ21fDA8jhcoSdka9hf0eihgwK6vQYY
         Q56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798711880; x=1799316680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IxcS0SBs0KqKROmNoph7/mUZM/oqhr7OwwIRYiP0IU8=;
        b=jnlMOODXAYhSb3UFLD2GCHDYSLEtE27FfomcNvym/Wgh/2CeeHc599+y5mk0ldEwc5
         VCdqoUdcYC5MOvJ4OVwxFMPnmcWIRnbSuBNJdoc5lYkSA84vEIIq78D7Ea85urKF9qDp
         nxLOU5+Akls3nGMlJs5mKEXFZ9wd4BOEgSt+ChEyP9sx0YsAJCxcTrpXDEjKOdUii+k8
         wrhMlVWwzDk+afpeWBGEwvXMXhIG9LZgCmQ1WFcF3blgHxj53xcyqzcuLr8CrJQg0ixZ
         fntKTwGfACApcZBkdxmDYjblMQ2BOaGAADGLCrCxO/3KAuh0FzMt8CsCjqck9t1ZGAsz
         s4nQ==
X-Gm-Message-State: AB4q+uH0LIPShVRJihTPpc+vjpukl9M/fzlzHIEiZpDwFslQ/hR4hZUZ
	Tyq8ldVzVAp8C5TP6MZtjwDY4seGVW+BGlG47WJWgxO+Rq/Qwzx4MTsmvOwS25k2Ez2XWNQ9RnH
	O7qs4YSxZx/pHVbjM7wXuevBlVKP5N+Vgk0R47De9GtIpjCldbVWETrRG7UfUej2h/nXlHQ7sQg
	1r
X-Gm-Gg: AZFdTZdWUuGvfcPpt4wOm01MtwSYHBfwtEZmM0Y3Lyobu4J6nZ3o8G8QJI0+3mHZvZT
	lVYA1NGzZXAwxu4GM2Avdnhvz2qL5uxnl5ztlOquJvgiNaAsA3jOgNQZgQsNSvuQOa6wE3gCnKw
	Mx+viUPNzAIiY+ZL8jvw1rh80I2x4TIVAKC+4F328q2b+/LesItI3mNaFelYWfPjZTfJBo2aw2B
	2gW+bnYxV1TAUTpFpqF8dnv94/h/vlqYZVCT6Tj5J8zo4qkVE1836kJZfqJkk2NlL3106WzyxSt
	GfZQWrzd6gcErlBgrDAo/z85cIyn7s5uAbLABm+n5zk42tDNRvWTPfVnr3ZiB7LOZ/PlD5XMrvs
	elsbNzS7baLJ4np6KJDbaUwQG+Kttm/nL0FDGFiWKf+jm945xYBkCk9Ys81GLAtZdobT9GoXGFE
	StKJObkzUmvpQVrArYg5IidjXMyYgM4Q6OQ7Qz5neoOwecWCg1KqiZHqHBkKr6kjhjcav2+iR/D
	qHYxNY=
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr30097600637.41.1798711880366;
        Thu, 31 Dec 2026 02:11:20 -0800 (PST)
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr30097583637.41.1798711879921;
        Thu, 31 Dec 2026 02:11:19 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm5416370a12.16.2026.12.31.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:11:19 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:39:13 +0530
Subject: [PATCH 1/2] dt-bindings: pinctrl: qcom: seca: add gp_mn function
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
Message-Id: <20261231-seca_gp_mn-v1-1-f180b71d9bf8@oss.qualcomm.com>
References: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
In-Reply-To: <20261231-seca_gp_mn-v1-0-f180b71d9bf8@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798711872; l=1324;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=jEKFwYkKlrdunqOm1cs+qxtG8vO+5xfmF/sPL6WidIo=;
 b=pQxAzFgKK82cv/VE19ItJOCN0fVbzFQo1nHlZG9wvIqn/RrRSfeQnjrq2/FTVg49kdvKYXDpN
 qzgFwT4uxAjAJmPQO0H6xdASN8EgP8EBD75t9ZIb2U+M0QbhjHWqvS5
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX2zccSNISjmcn
 +tLojtytTew1N/bNTUxyOFISvwYiKA/ReLKPo2ArWWiffqN3KfAN5g/xXyHmUK7vMDN+GC5xC0l
 d8IF4WbcvBgBKOI7RSI42KmkRu54n95w6nii41HnPjybeTdf7LstUOml+vwOQTSb1tvmkjEBPnQ
 UNYOjGA0zaNkYU+dvsl9ga88SlgcNS67Q4iyY3OJDs7ZHlaZU0LnrGr5D5SODeYH89nqUAJkJUo
 kwbVHVVCs6Tq0BKCABgI+VR1autk6lqc4bkYDPs/W0yuR8O8D2TF7dsHJsbT7AxLKVcaR6e9s3L
 pFo5gximvE4cjEvHsJJpPnv2cg1AKoU80CBXKD+3P9Z/1IJBDN0ZwWnru9aoYHf0eBNylhW++kU
 nXvjuYUYtNJZ4rv3ttYFUxBERSX72Szz5e/HmKkrHqm6cr6aJB7Loa+Bq11jY/alOX9Fl+/5Eht
 MxDFz/NjgWchVaqnZaA==
X-Proofpoint-ORIG-GUID: VrmxRUcdG1vKFNmAhiykYcm0BHZ3Ts8Z
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b362a49 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=e_FUYpkFfCrmwemJbGUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MCBTYWx0ZWRfX6NQ7PGvE2tU+
 kLTPY2Xk3zflBr0uP92cP6oOYUoWkWMK1X4i+zf8LJoWJQbjV0RA5ulqOGRZzq3Vq8cSzz049Y6
 9es+clM18TbJruhdNm2qQ/cGaJbvm0Y=
X-Proofpoint-GUID: VrmxRUcdG1vKFNmAhiykYcm0BHZ3Ts8Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310040

Add the gp_mn pin mux function to the Seca TLMM function enum. This
exposes the GP M/N divider clock output and is used on gpio35.

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
index be683e31332b..59ea561c915a 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
@@ -85,7 +85,7 @@ $defs:
                 edp1_lcd, edp2_hot, edp2_lcd, emac0_mcg, emac0_mdc, emac0_mdio,
                 emac0_ptp, emac1_mcg, emac1_mdc, emac1_mdio, emac1_ptp,
                 gcc_gp1_clk, gcc_gp2_clk, gcc_gp3_clk, gcc_gp4_clk, gcc_gp5_clk,
-                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, jitter_bist, lbist_pass,
+                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, gp_mn, jitter_bist, lbist_pass,
                 mbist_pass, mdp0_vsync_out, mdp1_vsync_out, mdp_vsync_e,
                 mdp_vsync_p, mdp_vsync_s, pcie0_clk_req_n, pcie1_clk_req_n,
                 pcie2_clk_req_n, pcie3_clk_req_n, phase_flag, pll_bist_sync,

-- 
2.34.1

