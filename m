Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095671;
	b=Or5ohrimACWzfK/F9W58iWM5AD/jRAzaj0IcH5ath5ih7W9Y6jCcFmx01W+DF0qYDW35
	 nC8CUB4/10D2beJApzohru+oz/uEiRHRJToOzE6xwekAXCOCW3qhovcGkJaMrys0QHZPl
	 y3+t3+orChPnCZywMhydN2lksW6BGWtDP4wyD4htRSUM0i71hz2cXEaKxW5mxCqHfnXcM
	 UneBBlhRtIS4hpssGCEJzisdCbsEuS/aXNtrlpBz9HJoJcI5kBVm3i0oaP8ig2gs0xUz8
	 WFe1Zj5Lr0Y4xYZaAHR6Ga9dtq+42FNxddm9KaE3sdKrhImK/8mphTv/jrXR9kEsBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JszNaCJD+RSuEMR+v53UE9IUvhE3N3/Ut6XYYdN/oHs=;
	b=c9HrN/WaUO5ePpbgcdCZZzVqjHvpRPy6+ng7y7fJ4R3eJPOYDe5xPsbwaSmU1l6/QJoE
	 6l9+DeMvoWXRsA8PM7bGjcElgPmZ+wg31jEfRhk9bLlNZHyNO0z1ImTlfk5mh9U3z9jgS
	 CzpuDYqtCJ5QUh0COjasnQ20g45aMB3AMjjIVzNgvoXlwJYPO9nSvo/DTegYaWfvP0Qpe
	 g0hERjKfS92btJEGwUsQspv/JUsSFZfyXrPJX/pYajX32PLYqzCTIbfQYhTWdokQT8/TG
	 d02OwS0lpxNoIVeSTiC2U1TfS2PP3r9T5z5vr7GbI/oSKxuuxT7lBSHk01QfuPsRhaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gx3KgG+W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9XvoGFZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CDB606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 03:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CDB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gx3KgG+W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9XvoGFZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LHT83942446
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 03:27:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JszNaCJD+RSuEMR+v53UE9
	IUvhE3N3/Ut6XYYdN/oHs=; b=Gx3KgG+WlUtXi/BVWWCet3xxB6scj0q07A4s0O
	nnUUpPbqaWMcGYiXuXAFl0UxEWKAiQMQAU4/IntpxLrbR8QGqLQ9W5e5exjQuJCf
	J2nhDopucnwgWCnj+DtTkCiaRiQDj/E7GGe45rjWGdE1FoMCv4708lc8Z3/0rULX
	fvKIwN3t2P/yMPURxU5r9H7pWVJye5a4DF6egdu7WsrumwpFp50n24C4ybCwdd79
	uNrkFeMYjVg8DzLqtsmlrythnvXKAdNAqwaSL2xStEviJG82zof7n9JSJRBSpbdV
	YB6nYa7uT0GrrrVJeyMeBieayFPGngCzk+6JO+3RqSV7HybA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfvdrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:27:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so1838733185a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 19:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095669; x=1796700469; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JszNaCJD+RSuEMR+v53UE9IUvhE3N3/Ut6XYYdN/oHs=;
        b=h9XvoGFZuRDSZ8g5kgBegPusPdrWF47P+E69/eBdkh3/yFHw1a7dhbO+JMel3fuEvj
         C1i1yXFUcrXcwVrUGoCm48gA9EybpPTZzn+43Nu7beHEHG6uIGcoCVAqySJ9FuREx3bT
         TKxNNJA34DrcC9PbewUq7tNtS0SpjbVQ+hlQ36E767M8Opdg0mCN6A+VpBScmU6ZbY4e
         6NutL461y6O8Q5tW0kc4WPMLwNH6QoUFLfMJl5TQsR3DX+r1dOnpTKwCpM+EK4FA15Sz
         LssyHFmxnUd08mbw4N7VNt9fVmKG6ExZXlevgCn6iUYY3l6LvsbMwajysaoHFwjmCLTt
         ngeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095669; x=1796700469;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JszNaCJD+RSuEMR+v53UE9IUvhE3N3/Ut6XYYdN/oHs=;
        b=pTMAh2fEbQYBnmR+Vmw3QLIR7zgVFigHdo3eyWS44v6Fnq/EYp7Vxn0acNc6xzN8Xq
         +HSrxxodX4gGGP7TbCZi7zqLWW1NePek06iv/1j1d2uWhZm39IKHBToFLaWrGywVTZD8
         XwfkBM+JiaF9jUkBKu/+Xx5+TIR0orae42OFra/QeOvF7KlOpVyHcLIWXlylh1Q3JYyo
         6WUdCCajGe7D5WHtc/7K0KZqpaxXpifV6/9bNzieNXfSMMc/i6IcIAfMhxMmD8wtg4jF
         K/K9ehCYlMD5I04yaNDS39R3KbQ86sSTLQ1cDkPvYVuyHaLpxESdEuhJYmryiXaShlrU
         UZEw==
X-Gm-Message-State: APuU4Z8oNm1fPFu+u2HCiUuGxT16Vffc56KDYWeBgz535pO1j3UrplD2
	F4Vhx0cG9fZXYNh9pO+xkbQF3TbQvrTgibBpjW30hF7YkMhzXmEA11rGtGJ16QxkMVPNTCpATnP
	AgRowFBDxZ1xuCszAa0Zb+satx5Bi5Ur0HIFfQj6MvOLRL3iRBeDyrZWMTmykhPz5b8lL
X-Gm-Gg: AZFdTZcjptBxEZZ76I1zwSpvnp5b5K0asaOqBfw+yUxCQVl3ADK6mPe7U3I232YM1Gk
	HMXO2fcafKGHG9m8eoFb9/bOGCMdThH3qVXd01jQOisJgZj+zOBx7u2WZJPBzJ4HaV+miufVgoz
	WAN8bHOK3sHK1RBhafeFGgKcqqncmIwyUbXRcgDDx74IRW/W7tYJpgfevBV6VtZ8H60WHRTl+Xs
	wbZ91kB2iqIVAzMrL9lf7TJgnKolezeQcE6Lz7X/EJN9FiWGxuCj4v5EBBb2MUxgWnU1c75cJAn
	FIpyuU3T5GN4M6wDn8hZsQ/JHNasiF58iDyFxfG1sl/iqycHKfIX7PfrhtLpHVSVkQud9fNOnGT
	SqPmWVkcFFnv9pWqEmG08GNg5Px4MX2/u0asGzWtVbj8Dt+29jxOzEHg2CEXNYn9eiLUc9YV6OP
	Rpbt9hQ6xyic6kiYIppcS6NQSqD6FttiRVr6vQPrWi
X-Received: by 2002:a05:620a:890c:b0:949:6e5f:7395 with SMTP id af79cd13be357-949bab350f0mr6399336085a.79.1796095668854;
        Mon, 30 Nov 2026 19:27:48 -0800 (PST)
X-Received: by 2002:a05:620a:890c:b0:949:6e5f:7395 with SMTP id af79cd13be357-949bab350f0mr6399333385a.79.1796095668377;
        Mon, 30 Nov 2026 19:27:48 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:27:47 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v3 0/3] Add Hamoa EVK IMX577 camera sensor support
Date: Tue, 01 Dec 2026 11:26:06 +0800
Message-Id: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAE4+DmsC/22P0WrDMAxFfyX4eSqxEqdenvofowzPVhazJW4t1
 6SU/PucdLCXvQiOuJwrPQRT9MSirx4iUvbsw1ygeamEHc38SeBdYYE1djXiEUYzBfNO+QuwVcq
 ZoW2c7kTJXyINftldb+cnR7reijI9l3/Gvvr1dbBIAmsmZrDsES7jHVxiDwqtVrZ2rTO6z3or+
 DBcsmGafOqrmZYEm0VKPIqtb/ScQrzvr2S5F/5zdZZQQ9MN+lUZbJ0eToH5cL2Z7818KEOc13X
 9AaF5GC4ZAQAA
X-Change-ID: 20260227-hamoa_evk-2455daf43d86
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=3021;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=s6vp31f8JBa9NHaoETTR2Uudrzb/EW6o1Lozgke+OjA=;
 b=OQ4+lQ0dk+Xls8b8m6JvC759LSd9geuBUiEOPv6/ZN8VkaAeyuQAJF+/nFv4M8SN4gajZAUnW
 Mpp2x/oKl0ABP+r0RyV8/S3T/v9cObzdtkLoO0Icc+mUD3B6ad2wt1n
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX2uu1xCJx1ur+
 VE0Hi8/dBbtrmtqNxgPncRn1pC0xwc9bXWnLXO4vF3zDMpMF7ALgxCojeiP+gAW+mkIs5mJrCBd
 UaOPEKoil7r1XOKomOslZxmgSHmxxFM=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0e3eb5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=m-n3JlnGHUGlcO4ZAO4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: pxcqtWKZE2lgpTJmPOyoHIvR03P0C4n-
X-Proofpoint-GUID: pxcqtWKZE2lgpTJmPOyoHIvR03P0C4n-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX5+cXdv0D6bRD
 1IAbbCd9fcbH3KreKz9NV4tvPPC3S2ZfcVwdUo5vCYcKclxSPIeCFk8ACDO6tTPbOSRWy6k80+K
 n07WOmRyY3WbozKyYYnReTo1TrVfktJ25wsAT5/qvrruEpdSKrBtGxjV9/ri3AZS+S+ONh6WUfF
 Bp3Akg1FR9ZFt57rE241Z5G2I9J0KQ5mQMn+W/abmBFVR+ArGpBfAjji6jp2zJDnar7mq0UB++Z
 pxjsx6OWRNs+JCELvwoq92f/dHP9DCFk3EopC8yyJIz+T1S1KZSMfbmG2hPqOs1ec5W7nKtHMdv
 ZK8H3TwDqLSzytImj3PaBiLHFykLO0b0Ki5soHLM8eLRmfVir+82LOQQYOjP6p4KBTABmMF3BOS
 RkSoqdQdLflQ8tNVMUtY6WWT9IDrkHLUz5XVKejt6znf58728oyRjJHVeBj0j06sUqtVy/VR78s
 xVNSTMnZZja3sVv0mMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010013

Hamoa EVK is based on the Qualcomm X1E80100 SoC.
This series enables the IMX577 sensor via CSIPHY1 through device tree overlay.

We have tested IMX577 Sensor with following commands:
- media-ctl -d /dev/media0 --reset
- media-ctl -d /dev/media0 -V '"imx577 1-001a":0[fmt:SRGGB10/4056x3040 field:none]'
- media-ctl -d /dev/media0 -V '"msm_csiphy1":0[fmt:SRGGB10/4056x3040]'
- media-ctl -d /dev/media0 -V '"msm_csid0":0[fmt:SRGGB10/4056x3040]'
- media-ctl -d /dev/media0 -V '"msm_vfe0_rdi0":0[fmt:SRGGB10/4056x3040]'
- media-ctl -d /dev/media0 -l '"msm_csiphy1":1->"msm_csid0":0[1]'
- media-ctl -d /dev/media0 -l '"msm_csid0":1->"msm_vfe0_rdi0":0[1]'
- yavta -B capture-mplane -n 5 -f SRGGB10P -s 4056x3040 -F /dev/video0 --capture=5

This series depends on the Hamoa CAMSS base node patch series submitted by Bryan:
https://lore.kernel.org/all/20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org/

---
Changes in v3:
- Rebased on Bryan's DTS changes.
- Added the missing PMIC information. -- Konrad
- Split the board regulator/pinctrl out of the overlay patch.
- Rename regulator node to regulator-cam1-3p3, regulator-name to VREG_CAM1_3P3.
- Link to v2: https://lore.kernel.org/all/20260508-hamoa_evk-v2-0-3ebdca3e4ae2@oss.qualcomm.com/

Changes in v2:
- Drop src clk.
- Fix typo. -- Konrad
- Port the code from Bryan's IOMMU, CCI, and CAMSS.
- Add mclk define.
- Use the unrefactored csiphy.
- Link to v1: https://lore.kernel.org/r/20260227-hamoa_evk-v1-0-36f895a24d8f@oss.qualcomm.com

---
Tingguo Cheng (1):
      arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera PMIC regulators

Wenmeng Liu (2):
      arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V regulator and CAM1 pinctrl
      arm64: dts: qcom: hamoa-iot-evk-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso | 76 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         | 38 +++++++++++
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi        | 61 +++++++++++++++++
 4 files changed, 178 insertions(+)
---
base-commit: 7922eb284658942bd2414df2536cadb2a1d7831d
change-id: 20260227-hamoa_evk-2455daf43d86
prerequisite-change-id: 20260226-x1e-camss-csi2-phy-dtsi-52c85c0d4da8:v8
prerequisite-patch-id: a12186bafac9b287c19fd719aeceb8ff1372dfbf
prerequisite-patch-id: 4bc923fa59ee4c1ff68e64497f11e937c0ab3918
prerequisite-patch-id: 4d000086386a3b344b1d6d345ab93d9b2b569615
prerequisite-patch-id: 9105134cc6794ab83dfd1c22126445e38a812e21
prerequisite-patch-id: 1f22ff7fc93d0135e8759d45955bf998b037e11e
prerequisite-patch-id: edb32e32f2b6be0b93f66d8da460c9f9de0c52e2
prerequisite-patch-id: 09444936808e801a58c83356c9ae95415bacc83a
prerequisite-patch-id: 348caa9cd0d1d70f181a47b40e2d75e8b25b5938
prerequisite-patch-id: aa5e4fda701dd8af0c5f9e9ae9f39771ceee87c9
prerequisite-patch-id: deedbed2643ca8a0f26bd87175d787d2f0c87417

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

