Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288639;
	b=OWSEl2JjoWrwyBUilxZpEy6+DrU7NFOpLdFz/qNDGMBjigl8mq05s3PyCIFvCJt1gjIJ
	 dyELbo/OpXNit3Sohkvw/fnY9oRMmGZqTO7rBUxaMqveNO6Yxc6S9RAljeih2wd/mfXJ6
	 CMy0yqhRpGrF/RMWdwrqgeVUBymODuT43rvb7wGcQWO7MwhEeJjQhXMuAjl8+oIjmtEs+
	 aMEzoOYUnZ9uILoSuAIc2mBVgkj78DOaZkjMnKkbxD+OuLPbq6BsDj1frueAZaGT7XTZ/
	 JV+a5J8CyUI38s4+TdBSvkW88rUOYnp4JdAAGY52xCv2xwNaZaSxCPVyelXMbPpwKUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
	b=kB2Aszb5JQGP9BgOywLLVbMmBryAff4vWVDDT79bhxDBRF/wiJW2MlQn29aSdBWJ9Wwj
	 KUR+evSjSzIyM62keyD/QjX4iJ2T4uROo0dM11ZE/ppx+zwzOoA2ukofvrtGH/dbJ0bSv
	 AHmWnSmfwcLd651jpECs5SKElPrxXb0zlkg7W8DkEsVoR3T0bfCxraP3l2ZhAR4dWTVPX
	 pZUsXcB7HN66wzoC2o3YnN3ikoT+OEMuJqzhCPAbm1OdGeas2Dj/cNZX3KLywGJ2G/rqB
	 zKPe7no3+KbV2wZ6BPYRfAhQCRXLwlxbZ6KFGq32fg/JTxCOypEH52grApN0C0+4xNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtHDuspN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7DLLOi5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BAF606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 09:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BAF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EtHDuspN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7DLLOi5
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jrKV3224537
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 09:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DFpeJ1EVY1CzqppHFcLqev
	R3js591D4Y5RmJCIXfIcA=; b=EtHDuspNpky9RMheWdYax7x4YvoHddUR1SrUo9
	PnpayLXnG15J4RsU/9z6J9RZOw9M4P00hXvER1wmL9b4ebqRTLG+FDpxjNGS1f5M
	ylismtjYkuMNNYrvI1hhvsTZwr7ZFJHhSu/euPS4aSjd7oxWFed+pa/QIBNHarRX
	klGvkBNAUhzx1VTVbAc43Cc1z6arKmeU/Tkyugyh95+UmUP/io3YXEHbVrEMk7LM
	0mJytFP+iblsWW0TdTXrSpb/SeCfPlXUk/0ZegB2/gO7/oZmugAFyH8IDUYrK/PL
	twKCt4wga2TqANACIlU0k9oWIf2UtHJa0zpHJtRIqoYl/Heg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyvd6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:03:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94967c6d4f4so1651962085a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 01:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288635; x=1796893435; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
        b=E7DLLOi5ipkgAsn/vKDNXlmbdUjoxDT4KbyCu52goaK17rAL3PMWQlWu3s08wRQIZt
         7vaJ8HJx4x5wiA8eb0zjHXPPRAWrBXFYvGVdO1JtY9wbbZBtViKFBg9JyH7gOTRmLbET
         zKzixy82MNeRFHCE2Hu8hbT3LAQIlfRxE6lSK5ecHi4tHS8qCt7q/pZ/EMMHbFbxWcKF
         0H+KZ3OCEgMfAHPGCh9yO77GcwyIDEFXQtXjf3nSTc/obknwuvia3BesUfg1x/pe9lHQ
         sqJLz46dajvwd+9BJpYj8fVPwzYWiSMqUKIpRJ6PfusrhqCovDJ3TWX967SV07ZBq5Sd
         PPGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288635; x=1796893435;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DFpeJ1EVY1CzqppHFcLqevR3js591D4Y5RmJCIXfIcA=;
        b=EJQH8h/rkDqlB5A9nYXWqP5K+fJ2tPrLopEGd1Pu20O1CV5jbqjJcSyNIllQXyMz8F
         x2llmArBMF/YEbSNoA1X0kq8ITjkLdB0E2sLAnmdBWqa4RH/vqe+zGrlcWJuSGzs5zHu
         KG0OxK0ly5pqd9qbQo7aHkxMBpgzp86ivBSuvrxisnLjNkFhUS/+RK4TUSNSgF2bIH01
         H+pEqaKwDcOxby2KNGSb5FMSHHH2oh6oMMXQFkmdcegmde6YwBnDaO3vJ9GJD1+yh5+J
         i56yneogMqYgRjyiAadp0Xx2KCmy+491DtSgaZZ14k240oopDai3NDN2k1MN7zdWvZnE
         7D6w==
X-Gm-Message-State: APuU4Z9tUXQSEE5dGxhvDj+TrYLMercTw/sibEUP428vHdhMKWA7dlQg
	pNMl4ZIn8Wtz2Ajco6ioCPZlIdYDu2gRWj7RnBkIXPUmhX5Su6Ezaw8QU+Ia40QHhk7mvy+AfgJ
	QRdVAczixrwevw1NsGRRdHCtWPCCbkyPY4l/sCpblo3IxerM37fMi58QKJUdmUEnypgkf
X-Gm-Gg: AZFdTZelD2zQr9/7gOc9puXT3XHvHzXhnTkmf32G3KpYskGT9Bq9hJDPkCfc9Ka1cpJ
	dwCTUvJKrtcdj8yKPf1yKtxHedGBt1MEdZDOor/APgPeqylNJMZ1T+64zcLJrL8TLIcofgEHwl8
	0BM4zkWPKrERzNu6BtALhQ5U+LYEnX8QfW4TiBAv/6ljz4+TC0ZXe8Ui8MjI4YT55KnUSsnP17r
	i/hQComNFYxq3H8RRcOzakZ/5B9wBoq6Vnx7GrgV37wokiRtmrK98r8x1xv0GlGELBitnJn5JN3
	UssqkPLQkr1TpNZfdax3ZfO2U9XkQsfTuxp8sm/yUgFt53JG1Z6C474ZWx5u6XGAYollMmCDvbS
	1yYz4G1CYGjPe5X3F+xVMZ6NYcrZ1vTX3d/zKzmNRr5YnHJnmUArj7oVKatrJqphc3xrGbI9olV
	I052ZXpG+Ac6xzBBZ2xVQQa7J901YfbbFvYRD8unk+DA==
X-Received: by 2002:a05:620a:410c:b0:94a:5241:1e with SMTP id af79cd13be357-94a5241407cmr1876139885a.1.1796288634782;
        Thu, 03 Dec 2026 01:03:54 -0800 (PST)
X-Received: by 2002:a05:620a:410c:b0:94a:5241:1e with SMTP id af79cd13be357-94a5241407cmr1876134885a.1.1796288634119;
        Thu, 03 Dec 2026 01:03:54 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:03:53 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v2 0/4] camcc-sm8750/eliza: Declare interconnect dependency
 for TITAN_TOP_GDSC
Date: Thu, 03 Dec 2026 17:03:34 +0800
Message-Id: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGYwEWsC/22Myw7CIBBFf6WZtTQMfUhd+R+mCwRqSaRUUKJp+
 HfHrt3c5JzcnA2Sjc4mOFUbRJtdcmEhEIcK9KyWm2XOEIPgokdEybTyWrPJvVnXtdIgl5PkCPR
 foyW9ty4j8ezSM8TPns74s/8qGRln4jgY0Q+2aZvrOaRUP17qroP3NQ2MpZQvPR44Z6kAAAA=
X-Change-ID: 20261118-camcc-fix-5548d108f801
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1959;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=Mbhcq5qyzpt1sGNtrKEchg2Q3eDZUIYm1WQ1CcMESbw=;
 b=t1sNvpS84rvwDt8yGCEqpCZ0RlL2I25w+kY9vgCsoQiV5/e32pE4/cqoa4pQY8P9Vq+RePAtw
 eebX1B+kNL4B+qA1LA5z8hIUJxcLxVlC31OQh1a5Sn/fixfAtPyqitl
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: flNC0sFCIGNmD2rbVcXp4KpVsEHrMHvO
X-Proofpoint-ORIG-GUID: flNC0sFCIGNmD2rbVcXp4KpVsEHrMHvO
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b11307d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=7Pf2AV-a0Mu3ELrywaQA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXzMnvYGrDIxHc
 FYs3lthZ3V+DaFuRy/mUohkJAI53dcLb4rIk8Tu+/MhsvbGYWn3qKIiXqlKo6xYmBku1I9sUUkM
 Q+WrntSsVp0RofoiU824ZrIiv9GZjSA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXw48knzE6oF9g
 wfqYvfgr98dZcOYwi47hNyqrugw3GWTHb3UhUsWDbHsJaSvAjX3ePUupYNj+72ii73e/0lkC5h0
 0vulv/I1xHf0kWX1tAywOaL683ApY80T80fs9apH4q/gPIWgqx9cw7fjI1ByUNsv1zZEn0AgDXV
 rK65VULAwWH1Wzbr8WI7uXihtRUIgnFYPQSQvaaeQOdO5a4hM05dKckoVvpnhkg+G6wEd2oXJkX
 nsJedahsNOeO+swAWbuDaeUBfiIv0FEysUOQhVLcGmeJwkWYvqr0Pm+YA3XojgsnPyRNlJ5e7N5
 3ev00CDugmC46ygTJ/u7Ks/mDWSSUrxiNt3emDE0FytSZFCupsIVMn2gSCwnWhZgrhxw+k9XJP9
 ZeSM6yyeJIsWKeFF4R8J0MXrC0wjCMWtakU87wWCK+7Is8OPVpoPmc4bae/RAuEe/17ABogGLur
 WE4lLN0++BnNmhTovzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030035

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left without
any client vote while TITAN_TOP is still on, MMNOC attempts a power
collapse while camnoc may still be active. The collapse then gets stuck,
and so does the MMNOC BCM, so any later bandwidth request through it times
out in RPMh:

  Error sending AMC RPMH requests (-110)

This can happen whenever the last MMNOC vote goes away while TITAN_TOP is
kept on by another user, e.g. when the CAMSS driver runtime suspends while
the GDSC is still held by the device link during probe.

Fix this by declaring the interconnect path on the TITAN_TOP GDSC itself,
so that MMNOC is kept voted for as long as the GDSC is on. This uses the
GDSC interconnect support added for the Milos camera clock controller [1].
On Milos the missing vote prevents the GDSC from being enabled, while on
SM8750 and Eliza it shows up as the MMNOC collapse getting stuck, but the
underlying dependency of TITAN_TOP on MMNOC is the same.

[1] https://lore.kernel.org/all/20260501-milos-camcc-icc-v2-0-bb83c1256cc3@fairphone.com/

---
Changes in v2:
- Keep the SM8750 camcc DT properties sorted.
- Link to v1: https://lore.kernel.org/r/20261118-camcc-fix-v1-0-279d269e343b@oss.qualcomm.com

---
Wenmeng Liu (4):
      clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
      clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC
      arm64: dts: qcom: sm8750: Add interconnects to camcc
      arm64: dts: qcom: eliza: Add interconnects to camcc

 arch/arm64/boot/dts/qcom/eliza.dtsi  | 3 +++
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 4 ++++
 drivers/clk/qcom/camcc-eliza.c       | 6 ++++++
 drivers/clk/qcom/camcc-sm8750.c      | 6 ++++++
 4 files changed, 19 insertions(+)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261118-camcc-fix-5548d108f801

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

