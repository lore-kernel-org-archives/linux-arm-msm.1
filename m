Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070417;
	b=TZG4Hn4LISLoPd6zkLNI/m16BpWQ+PJonqV3RcpBxcrL50W24+dtca5BuFt5ihYnbaHI
	 SGFJ2HZd6Brl93+lkCRMmAmRYM6tUdM/PBRryLd3yblqTsy1bUBFZ/GHnLFlf13L5dtQA
	 4BuHpLWKKx1fvE2u7hHhE9jfaY5C5bj8RG6Ptd4ekjFxhUDYZ7VQ7mcxpOIt2XpwTAvVz
	 SP5EjWCTLFWJeUy1nS2579OqRkhlGF0OkFbdd3Yq2Wu+UNP73jbbnKigblYrImkdFcv8D
	 my/CuMh5SPfGOn2+mtwpq3oh+gC4vjXtNnf5W4+2VVA53KOe+GcUguzFuDku/hrIbpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4PGIzKRPtVAv5oZ8rPh/Z4z8oySPxd1Pm4sUouEk45g=;
	b=fgw2vV0YMBJRmy+Gs9gyB03Xoyqu8kTX5TgLPfL4FwvW5O96Zy9qmFv9nT1i7JmIi050
	 4ivksvdrqQjRhp2zQmaweUpnJdpeLtYYn94tVTSMlgu+/fpRbkrDVcWgHdvRjJkcP9gp/
	 31bau9vsuur9CoN45LGfZnLm+4opvwKq+yXvOEwkyE+TPQCHgLTqrze47137Urb+r7iKz
	 y2v/zL2JasRPjM9Fg2AGLp4AbcyY+CW+VGItbUvGeBgqU/0X244bKZgEDzjbrp7HdKGOk
	 uaGXiET14Pmf/1BDKoT94wo+cAwamvXHQbblsgh/v8HMvGCJATMV9Iae+nfzJY/WUMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BLGbLIkh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cnEAOMK4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D05606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BLGbLIkh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cnEAOMK4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58vXq2605930
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4PGIzKRPtVAv5oZ8rPh/Z4
	z8oySPxd1Pm4sUouEk45g=; b=BLGbLIkh5pdsRCYSyziGZT3fm2AwhXM+02Q7BE
	PqmeC7Y7iiXCRKfhXxklIp1ZylP4MCdK6v9OgKglWhWZV9vz9ZY3Pimy8EZztpD4
	FtDd38RNGLSIWebfAyFwCzudrnrJPEIGnVw07UXc2jHcG0hZr3IqQSu0Ucdgex+9
	BsF1v9f3zV6ytS9Yf0OvEBZr9U1goYeMj/XAFYwzEirp0D6ZreFilINVBzWC35d8
	lIWdHV4d4Gg0LNx6vW4V10acdukTMwSC1seHNBnl15rX6PugHmHrBVvwb1p3RyW0
	oEu0T1SrJUg0gAhL16c3ZPd47CdX7vVoRJ8SaKxX85WcH3Ww==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt0fjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:13:36 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso1124970b3a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070416; x=1797675216; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4PGIzKRPtVAv5oZ8rPh/Z4z8oySPxd1Pm4sUouEk45g=;
        b=cnEAOMK4iIdUIWw3blEiGbh6Y44UQm7eARaO5QRpiT3dKhmOAmQYIxwnG+D13MDwG2
         0xjcGopBY1ZutL8i50PmbiuJQ2QoGB/2ZS0TGAholYNDJjOXSQ9cX3qin6gz0H7ZZ66D
         jVCdQBtIUr6WNFC1jjqBuTQFs/Nwdb/Qiv7Etuml9YHS/6H5FEf0hXWK5Ll128UdWKk2
         DiNtRhCKhws4D213HQBAriwfPWa3WT9WYskSAzv/bPK6W0RMsd5+/sPq27E6rWb+TrWt
         znoLbT9EmuvPi9Bfp0c6b/4mMoFgn4vi/vYQ7cb68209BGpXhVNv4hJ7X+fIaYyMS7DM
         kYmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070416; x=1797675216;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PGIzKRPtVAv5oZ8rPh/Z4z8oySPxd1Pm4sUouEk45g=;
        b=u5NvB2ZIzgnmkMZWW+kIJ/fWmx0CaJt780Mjhc//lQl+H/Aih9DJ7HGAJDcCKjjAhK
         fm+5dqg129IxN9pZux5Ppk1hlNNydAJuwVXEjQ9QKdKzizetMfU88E2dNRriwOLma9gM
         rvx20VmUR8and/dyseGkOS/qr3EsO0ZMso4oJkXk383BSV1JOc8WSA0eRhmg1+/v7EOf
         TdcnOZcXcu3EwrEIHWTPfHG6MmEXG8kkWw5IL0RjJ+96zVMAnlo0jFo2qI15do/fasPQ
         a1/jT58in4p88XicDlX3ox4z2nPX8UytY53kS68QvvBC0mFI/wxXoPLmgM0hdnATr/TS
         PKbQ==
X-Forwarded-Encrypted: i=1; AL+hErGfkybb42TCWpJCuplXgIaV6l4xCSCjsqi7jxy4DCK2mTs7F1hHyRzzmuexQW0Rp0NWVtbSdFnPiNj64aSu@vger.kernel.org
X-Gm-Message-State: AB4q+uEsiT4quoSeVSCPxF5iMBUfgyGDzj6cC1xZingDt+iqM4y6yog3
	Uu2OXmf7XtPZWjwx8ymwUvpQNZyshwlKCevy62eJ9xg7eL2kpfWyzS2w1lB4SV310PkIPjvvcgq
	TxEYPcH3YU07cgaJLosbggf7ufh0Jt93BRtXhEjBTyXtU+lNTggtlr9DRQGdWggbj2EfRNqqTgA
	wi
X-Gm-Gg: AZFdTZc8qh9QovenIp4RjX31uNLLgHbODZ9RfyoBsd+9yHbVcnh8agxovSTAgih8Vbz
	p7mRX7PXdNKUKf2Norxr6SATHL9vYt1V2D3l3m+3bI2mYKBMSn5dVJQEXyWty2+Z6j3WnvZXktf
	jfqfTDRqBdR1eCT/QLUjUnPvhkfGdvVFFts+/+G2rGV4DOTabAkW/2RZxoR6MqsSQLsRSU1emzq
	lVjhDDeQJxLc0wLhqyG19u/rIChxQZbQDYSS0YQMK4In/zxZy+FZ8mpgdY3gUDMJqHdh08yd8Fc
	qW1fl1n/KTA5PhUWC+qvEPUTOcriA4FEdoIFES9uTL8TGdPob6o1J4gPzCSEojU4BWOGdTMTwPL
	mtqJATfi3Gpv80XqS6YR4mEJDBgvbV9Y53sVQ6WanoaG6BchB64QNkMB4W9DT8L5lfGrXv9i0B/
	R6tBRI4rb1FML4SkJw07Go
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr968859a91.30.1797070415767;
        Sat, 12 Dec 2026 02:13:35 -0800 (PST)
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr968848a91.30.1797070415310;
        Sat, 12 Dec 2026 02:13:35 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:34 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v5 0/5] arm64: dts: qcom: shikra: Enable audio on EVK
 boards
Date: Sat, 12 Dec 2026 15:43:17 +0530
Message-Id: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAD0eHWsC/32O0Q6CMAxFf4Xs2ZEJiOiT/2EI2UaRqjBZN6Ih/
 LsDTXwzaZuc5vbeTozAIhA7RhOzMCKh6QPsNhHTrewvwLEOzBKR5NvQnFq8WVlJX6OpakdcNik
 kqYK0UJKFs4eFBp+r5bn8MHl1Be0Wn6/CwuBDlvvJWiRn7Gt9ZMyW7Z/MMVtKcN2AAlGIQ5bvT
 4YoHry8a9N1cRisnOf5DQ1Vg8DhAAAA
X-Change-ID: 20261026-shikra_audio_dts-af3e23be38ba
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=3123;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=iWCTA0IUwUNxSer3oK1wbJWghiag8Hvr4nb7kqg/xCQ=;
 b=UJTO/7BxX1064SOa6zsy5O6BrCfcpYyxD6WiPxlZA0S6HuXu8nWN8bRlIIVy+OXMohc1+UKd+
 Fvn99/QVYlECnOl+uJBKybrXx+6mvyuZTzdKa9fuPT+9twSqdKVfyoM
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1d1e50 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PwBYa9Ld8BehLEQJXyUA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX+s5zXke8Kvq2
 OFRO3OhMfEuDHRiNqt6G04HqSd8RuPJI/BtN2dN2uQSV2zIUu5pvUCkEZ7A/DpgqrxANh9Tazjq
 cihEKYyBlLEGAthqUY+y2lWj2s7GQKv2wIMVgP59Phb/1j2cx9Gnp6K298ArEHqqI8/o+zfrWm0
 2GW6lNd2WnXSGfcvs5uSzbKGQocAavrBURw/6Xq/pu1AVMkCB+c49Vbh58xZbqZDwKzfIy9NEJU
 sHGVT692H1g2wQGdCxqFCzOj7tag2rNn4euCQtXqyGpW07L8MJbO8GqOLuy9xojHG7HKYZ3YLA6
 +p+1aqk/8W209mJws/lsDf9nUPjaKzaCUJLn1Prkyb5QSFIOyX2x4XWjF4Aoyt/CfbMS1HaqtCg
 XAFNvnBQIKQP6E4JDCrEO0Ogs5hkjQfwTqF57vshz5Qu3ESuA0FxlVVou/SFL1aeqbjdQj8j+cC
 0OLXHwzkA5X3ZiaSX4w==
X-Proofpoint-GUID: Is1lMCWlvFcZTNpbw_v09UlBz62fMvrh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfXx5W+mffyw2lb
 orAGjRsrGD7BtLJVjdNucfgvbluPMaJSHaTj+Sxk1ziqkrUZtfByurlCpxqRFbCck75GY3wsFIo
 xkWz9s8XWOPPCQSbUtadNSbvMluLzTo=
X-Proofpoint-ORIG-GUID: Is1lMCWlvFcZTNpbw_v09UlBz62fMvrh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

This series enables the Shikra audio path on EVK targets by adding the QAIF
CPU endpoint, GPR/APM/PRM services, SoundWire and LPASS macro nodes, and
board-level sound card wiring for CQM, CQS and IQS variants.

Shikra EVK variants use different audio components and processing
architectures:
- CQM/CQS use an I2S-based path with WSA885x amplifiers and
  PM4125 + Rouleur codec components.
- CQS uses modem-DSP based audio processing.
- IQS uses a third-party MAX98091 codec with modem-DSP support.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v5:
- Rebased on the latest upstream tip, as all dependent driver patches have been applied.
- Added QAIF defconfig changes, as the QAIF driver has been applied.
- Dropped patches 1, 2, and 7 from v4, as they have already been applied.
- Link to v4: https://patch.msgid.link/20261026-shikra_audio_dts-v4-v4-0-cfebe0809467@oss.qualcomm.com

Changes in v4:
- Rebased onto the latest tip, as the SoundWire changes and new QAIF DAI IDs have been merged.
- Added Reviewed-by tags from v2.
- Fixed need-pick issues reported by Konrad.
- Updated the commit description as suggested by Abel.
- Link to v3: https://lore.kernel.org/all/20260917-shikra_audio_dts-v3-0-9a49e1ca6370@oss.qualcomm.com/

Changes in v3:
- Rebased on top of AudioCoreCC/CSR dependency series (v5)
- Dropped v2 patch 2 and moved it to the driver series.
- Updated the defconfig patch description for better clarity.
- Link to v2: https://patch.msgid.link/20260910231642.1794948-1-mohammad.rafi.shaik@oss.qualcomm.com

Changes in v2:
- Added GPR node for audio IPC
- Added QAIF CPU node
- Link to v1: https://patch.msgid.link/20260910231642.1794948-1-mohammad.rafi.shaik@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Mohammad Rafi Shaik (5):
      arm64: dts: qcom: shikra: Add soundwire and macro nodes
      arm64: dts: qcom: shikra-cqm-evk: Enable sound card support
      arm64: dts: qcom: shikra-cqs-evk: Enable sound card support
      arm64: dts: qcom: shikra-iqs-evk: Enable sound card support
      arm64: defconfig: Enable Qualcomm QAIF driver

 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  | 196 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi |   5 +
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts  | 224 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts  | 163 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra.dtsi         | 172 ++++++++++++++++++++
 arch/arm64/configs/defconfig                 |   1 +
 6 files changed, 761 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261026-shikra_audio_dts-af3e23be38ba

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

