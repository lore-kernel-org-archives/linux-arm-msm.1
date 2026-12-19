Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678785;
	b=fPU4SKUfwqPf54jJuV+1Ex/9q1r3ZuF3Zp3Go/zW5Gg9c9T6Fo/rhjafzuN1fZiThPl/
	 BPO7VMN0f2khGGK7BVgmCL3m2ZcPIPwQ8is5GVR8NtzW7Poeat91lCFa3syIE8ZyLFkal
	 XPkicWlKwSKKvE4zT/YFcKTciLCZPhT0wmCKxHYjEW0Ln+vDSbkiTk1+jZuUjsH3Tvf3L
	 RyJqbabH/VdayLjsKCmTzjX3+u9g2b1RBHpRh7CWCckaxhPGUFdYF4oEj/9FwmBTRSih0
	 O6iqt1hOx9iLvXQo4X6R0js0cwc3Lq6BtcJluZ1NL1ij4U2W4ACKJgE1LZ+XxSYuFWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
	b=T7WIXCGosoJUrW4jky0KfDoem6BvnO5lYtt2FeVedo3q0M0q5TwgEBH4V2M33bFoOUIV
	 ouBh2dI9RBjA75SK5JuzCb6BTpiNUoWk00rBTjiFRDicPXZiTsC+zPmdSXcMxQYxWTrhP
	 bgSIia8Yo0PMKZc5+c0d3xsmGG1k/MYckjn2J+lC6eZh4aV9L/9GmD/5cOrL2C3+ztSrK
	 HfzBB4GYPQjjliEdI54OwmGA0Mmbsmm5WHgn6wqRff216hMDmVMDSq31bAhp+nL3m+0YS
	 8Ln4HU6uvBfOtOM0bJxaNWCTzuv2/FRwewBAqjRJlNANKMgFl/5uqxAjVIY2RLv+ruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CssqdbBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P0VDvagL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DE1606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2DE1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CssqdbBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P0VDvagL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6txWK2071372
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jrpghuRHpLFGAEjuRWRV5f
	kCEbsFrefWlgjOLUHhWd0=; b=CssqdbBHS3wptOd33XgpQ2yHsLFbZXD0XP2FR9
	sNYjEIrBSUjtouZ23jBqYDa4cvD/oBbRDtPGIN+s71DQ0f4sVKqUbrxgIvVkSqy1
	ISjbi3eQF05WLxnuAtADkWkQgKChU44avUneqWL/Bmh5GAGRx0WXiGYn0kCPVZld
	oTSuLSlOS7giu6EyNSS9EzZD9hT4SajQzf9tsmgiREXpgYlQQ5fnRg/9Bh9GFfyw
	YUrDF5dEzMyrivzlX3PtyuObsuGqol7VWKZd6FblXEM4+d2DWYfxg21XCDO9xeKW
	cPTGySvCsaqgnzhBvi8ckCHvUzBWtjzMCtnb/u54oGVjgatg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0mft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:03 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso441332485a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678783; x=1798283583; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
        b=P0VDvagLt78ghBgE0Pn2Xb9XXcQ0PFXlOx8li+zoLxosbg4YEasA1hXqUOhNl3pLML
         O0llde3DHf8yoj8YHednZ4y7ZUFw5BYOjp80jAY1IDg2AIw3eNuAmSDiioIVEmWYbR4+
         iMyxyfcIHwPYIRgSg9GnMPUy+jm7L59XyNUYjYbsYimflA//MyGRU91oEAfZ88LkAM7W
         VzU3pfKsG9VG3vbSUMt0BWCVgqfm8zj3TDdCOE0nC8OKKQCl2wYcOiML1m0cRJqX8RUN
         zpQZYqq+kZbygu8RdPWgCzX1UxN6s2v4ventCoRAr3FIlLip4WyuLWfCj18nHpapF94n
         nymQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678783; x=1798283583;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jrpghuRHpLFGAEjuRWRV5fkCEbsFrefWlgjOLUHhWd0=;
        b=f8e8vVtjOCqIirnbH2FejrKmrRl+bUC0GE/wHQuwz6vXtvH/QhTMnod/HwDj4+tBSF
         E3Hyzvr0/rq8cLFxBx3chDrFXg/Lka7DyFcJK2UDSYuSp2sqjN4hA7TrCwtwzsGpDYjq
         x/daouEK2OjL+2TmaMiXAdd9tCx23hjE+QuDHlQ/875a6iuHPjwP+OQgoMInBOWH0k8s
         ByKc0oJA7WPR9O/cRciSrjBy8Qdt6wYbqGXMVKd2SOvDreXluHYtob9TIJW5Z2Ya810+
         6liAoRTwutn8hTP08o4A/wtKKBagYsjwGlge2dcld99/i433vkbXKQvi4RGMc3gllDWY
         pOlA==
X-Gm-Message-State: AB4q+uFa49loZbFVaIbNq1VaJJfoPUnu7bvQV/r1ja+atRpyV2HjgKYC
	W+rA5Ko7TiSbH0raXy6Ut7M+S8VTHpw2goZ7D4Npwt7k0zxFOn7LG+vw7yKlqW1CmTt1lXWvzFA
	Ai81JGnCwvvU9kSlKXz68S3QePQK4ImhGxG9Xz0Avc0BUentmA5CpynCQvQWSisaQuuJu
X-Gm-Gg: AZFdTZdtNN5itTINyGSnKl67wJVEyPljIeBwh6wnZAuvXxd//3jLe2rtu4Zfk6/RLWZ
	sUVXe/ShaLP4Xl/Pkhotnvv2L/a0U1UeIQPfbG05br/lL3jHNl9itsbWfbqWjAIY6+dYFietLdj
	iJ9AUKvBNKXXig4ga/0QtIghEChO7Xbhvk2WZPrkGP3L7kuj/dfXXJmvj1Ucq8kI28zEuebRoly
	DvKUxPbPkFIKrOMAkOKH6JGriUCR7+BT8JwGEyUL1Hc+UHkO142u/8U41/4+IqkWOKQhQquU48E
	hHzDz6eRdwHTst3hR90EtacMbLUyS4DucMLfys0A7EnVYUHzYfSyv58CMH5zUUR6Xa+T8L0gIUP
	m2Spz3MmajwuTjmtTFkwspf6+FYVMazj3C5LLQdfbKwq1nAuhAELk6qlMLhKGwE8rA/GAfn4UeG
	/WgOCSwQvhuHA0ZM4erTsekNkfHhdfbMBeYiIdq2ay+VlgU5jVJTalzRGwNZaHv0v3uYxqcCqm
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id af79cd13be357-951d99b0babmr233061385a.10.1797678782940;
        Sat, 19 Dec 2026 03:13:02 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94b:5af:31ff with SMTP id af79cd13be357-951d99b0babmr233058885a.10.1797678782432;
        Sat, 19 Dec 2026 03:13:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 0/6] arm64: qcom: enable display card support on SM8150
 HDK
Date: Sat, 19 Dec 2026 13:12:56 +0200
Message-Id: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALhmJmsC/3XPTW7DIBAF4KtYrEvE8GfIKveousB4aKjiOAHbS
 hT57sFOpHbhbpCeNHzz5kEypoiZ7KsHSTjFHPtzCfKjIv7ozt9IY1sy4YxrYCBp7gwoRtuYLyd
 3p96llqIUiKphxmsg5eclYYi3Vf38euU8Nj/oh4V6TyS8jmXd8BojjctIfd91cdhXtTa2gM7Ug
 DYoo31goIOsFZg6CCcgaKmaliz6MeahT/f1hAlW7N1WbbadgDKqPEjLjcfA7aHPeXcd3WlZvyv
 Pyk78L2W3KV6o0o4ppg0Gr/6hxC/Fod6mRKHA+nImBO4CblDzPD8B89tIC7EBAAA=
X-Change-ID: 20261014-sm8150-display-card-e43ee5b08c61
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3201;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+f2cymKOvt446m7tAqlX/gp3Zv0zeOfkNhJnVcl4PrY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma5A24QBQsCxfLJTtaOlAO38X52A7GO305mz
 wBKFUAiGEWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuQAKCRCLPIo+Aiko
 1XYQB/wPkRjEEaF31E+SF1GjM1ii26isRwxol9W59MboME0Ht8V0X4+FNsv+EKpgYOl3jTqU1Jk
 7Xzxy/GnBLFFYnlHBz/LIH7sCXk7b3XfdJXh/Qz0cAGPyaBunLvAmcHX42i0BhCUps8biKVU3x9
 BfxEHY3/la5Gnj9uBFxIFnCkTSE1rNL2/HfHLTZ3I/gEKS37TtVb8GGHaSl7TWi6o4vdhxhqn6P
 XLTSak+9cq1cQZFes8mAjMsuBEM5ve/baALXvLOfhgmdNSSgJtphVyPmQilejC+muz1fcuCMDyn
 Y53LOf0caFCXWnZkeiEkUoCVaLcnMCt6RVTo7wG4ZbW11Fub
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX43xwuwAColap
 vsNmiGeIBrcUAE1FmAzfNbOhO7NsPp5JHkHKrnYPO8pnrD24/wuxKYZ3mvDKCOgP11q14kLPJXK
 I/q4Xis29rsy1W+Iku2IhTpvNrYP4DM=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b2666bf cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=bhf0sn73Kcn6o7N_j20A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: HEwZ4ij_-E0g4NehrmwebsAFqzw-dQko
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXymDw7i/oNGNZ
 LQGZON8rwDzqbJw2L+QKhsFUnecgG+RTUgYpswgljwI9Gkd7iomBX5zNqhtvO7BDyaU+nSlAQDx
 vNsk3yty/6Qe6Er9qodfl7eTq+vAU5/Et8KvRnJyRRxAxiY1dJSvz1Mbv/RvHz2KeuAJJHaq/Yw
 BAt8lqJiUQUgw4RYcS/UsCi61R0kS572SslniOc2D2o9+Y2E5oFztS4dsSFH/u2VCZtgmBVGH0i
 ObXVuhhMJcykPw6oqg9GEBXgHu6qzleHsGA/x4FIOA+LXhJDh+DHLpK/lldsYMbmMHv6wU+x/aJ
 dLgpSXWjhArtro2fyVBxW8d7J+VEI/YwzqoUEGDzxPMvQH2iUbiZUztpMNGHSLX/u0DmpdQx9HG
 px4Bh3nZZOGrsDCDuEmgKNZ1/1R1aDDQ/NJyYF0aWO8aP6hd094TLdzs+UHlM4V7wF++Oj4i2nA
 fhDWgPE5bsEiWtoZuMQ==
X-Proofpoint-GUID: HEwZ4ij_-E0g4NehrmwebsAFqzw-dQko
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The Qualcomm SM8150 HDK can be equipped with an optional display card
having the same panel as the display card for SDM845 HDK, supported by
the NT36850 driver now in linux-next. Enable display card support on
this HDK.

The patches go through different trees:
- the WLED fix through the backlight tree;
- the MFD binding references the LCDB schema applied to the regulator
  tree (487f55870c60 in linux-next). It can either go through the
  regulator tree with the MFD maintainer's ack, or through the MFD tree
  once the LCDB binding is in v7.5-rc1;
- the DTS patches through the Qualcomm tree, the PM8150L one after the
  LCDB binding has landed. The FSA4480 address fix is independent.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- WLED: read the brightness before the WLED5 setup, dropped Konrad's
  Reviewed-by as the patch changed (Sashiko)
- Dropped the LCDB short-circuit fix from the series, it is posted
  separately (Mark)
- Link to v3: https://patch.msgid.link/20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com

Changes in v3:
- Rebased on next-20261216, dropped LCDB binding and driver patches,
  applied to the regulator tree.
- Fixed WLED5 string detection leaving the module lit at probe (Sashiko)
- Dropped stale review tags from the WLED patch (Konrad)
- Added fix for the LCDB short-circuit restart window and count
  (Konrad, Sashiko)
- Described the merge path of the MFD binding and DTS (Krzysztof)
- Link to v2: https://patch.msgid.link/20261019-sm8150-display-card-v2-0-86c05068efc5@oss.qualcomm.com

Changes in v2:
- Dropped WLED patch, duplicating one of the applied patches (Konrad)
- Rework the WLED auto-calibration patch, also dropping the reviews.
- Tighten voltages in LCDB example (Konrad) and in the DTSO.
- Renamed the node to regulator@ (Krzysztof)
- In LCDB driver, fixed handling of pull-down on disable, fixed caching
  of the state, added REGULATOR_EVENT_FAIL and fixesd short-circuit
  recovery (Sashiko)
- Link to v1: https://patch.msgid.link/20261015-sm8150-display-card-v1-0-5c14928cef29@oss.qualcomm.com

---
Dmitry Baryshkov (6):
      backlight: qcom-wled: fix string detection brightness on WLED5
      dt-bindings: mfd: qcom,spmi-pmic: add LCDB
      arm64: dts: qcom: pm8150l: add LCDB regulators
      arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
      arm64: dts: qcom: sm8150: add MDSS reset
      arm64: dts: qcom: sm8150-hdk: add display card overlay

 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 arch/arm64/boot/dts/qcom/pm8150l.dtsi              |  14 +++
 .../boot/dts/qcom/sm8150-hdk-display-card.dtso     | 113 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts            |   4 +-
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |   1 +
 drivers/video/backlight/qcom-wled.c                |  65 ++++++------
 7 files changed, 170 insertions(+), 35 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261014-sm8150-display-card-e43ee5b08c61

Best regards,
--  
With best wishes
Dmitry

