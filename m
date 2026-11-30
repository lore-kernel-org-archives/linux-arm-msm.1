Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074295;
	b=ghKmg1QL1nErdh1Geo+u5fnnAlshE4+Jv+lDfe3SPxa8cB49d9PxipxTnoibeBHoVYaV
	 zwv5UzAIW3H1/sYYxLmQYHF/lcElJR8faKVIE8qmQkIOpP1EanyhUBhRsHJcVrSZUx+MY
	 DbdzqBmvnAd1LUlVLRvCSbvYNXVZqM0us6xawNBv3F6YFRZeXRWGbCRLLywacbrlflUwb
	 NcsspGhjeqZbUITYqeNhme+nwlXeOftYKzwMB/pPL2aCvf7/ouaZAdqCGB3k2WA9moTyJ
	 BpM/pfqr/o50XhFFlSuCvku3xP+rZmFbiZJKdOfuL9hTnrfl3vefFAHvabgSqKWfQdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=;
	b=KRi4OO5MzCOOsK+R2PN7EkLbXQ0hubZmirrfBn+UV4Py4tk6GmfvCvy0wUsCM4QojrG/
	 F6UTxuB7heDT7qEVJxLQmiWmC4vwgBcJqe6xQBJbeUyPGSHVhnAFMxAhw8j0QFIFH0sSA
	 VHYYQuHw/zgwobIDag6mdHb5fDsKaGrVrnA14NZFlfnWkVj/gcN4pb/0DVX0Xfq/yIBfy
	 +AS9IY9nzbXRViOA/uIeTh1VtC4P3jGfIa8SSzgCGUOFOoCf1Ta0vcg7VYf+ZcjHH8Mnb
	 CYty4iXsWTXnN9m6XJMtANDgOr9UjVojMGuKR8hbphQkx3ni8uM/MVrzy9F6RuodX4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3o7xwE+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSUXceX7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229E7606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3o7xwE+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSUXceX7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQAPW4082913
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=; b=T3o7xwE+3Ja8qck9
	hIIG9aFovYctNI5oxnFT2nMDh8S/u7ySt2Cewwk1DFR0nGcATyLr7eKG4bmIelAE
	tTOdl8TarIuaQFOXlu8oZy7JFQ5PqEIBwV+35kjU/Qa5V3Vs77BrbTohPYI6uLef
	Y1CqmSCIChIUUKbuFDWycVavDqHc1K9/6372QcBCRLRVzVh4nhMjd5crLBeHLf62
	q4eHp5zzanMtRXxxoh3a0pqxa+5ki39XmcR8heSHsTjVvdw5cGPSoknpkzkXr2ej
	X4JkTeuraq++is7OhDVknvgoenJ47riHHKTJMkKtGPk4XOXS7rN3GrHzCY1vhQ6g
	v4ckRg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98uda9dd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so5175420eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074293; x=1796679093; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=;
        b=TSUXceX7zXwcXB+z+XWdYxtVTjfEFICtrWf49nB3d+j45rWMmzLAjkeCvQjOQ1VZk1
         Wuu3EPsxzT0VpMdzPTJQ9d48L1mVVcxyKJHvIFxRes42k9mO6bs/m7ONEpOhuwBrKBui
         UG+VgWd/aiVRYKMX3dXxG9xvrgOvRc0qaEA1CO4egIEKijzuHoi4jTpMZno2zJ57HZXN
         7OWV0AN4/+iGHyRiS7Kuz5KKjc/D5pZkQOyQFN/IDE37kp682V5qoUnij2wtAUHSHiZf
         7SMxbMQ5r7bTRum2fuFeSynhK2KvrlecnzLvb9T2XyktGAxwB4onGPaR600Nuxf7uvm8
         RLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074293; x=1796679093;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=;
        b=OMm+Q9ns7XmfFOBL2wthVuBMmwNIhfTNT8eFKv7GTVjRe2oWCRkOpGz5HxyXd/OUrv
         DRiF7EoRJAQmWpo0zOhljl7qSXoB17qv8YZLJWhTb0XmBDEn7gTiG1PDN59wdXNEnSl7
         oR1RWWFLimnIPUDZdzEetshAW9JHASMnAMOtdernN0Ep1maL9xVGsLLFfjFJQxDJqTNO
         36hqzQAjsB0JFOhRi2sD6IrlYkptOQx7FsgYGFEv82XQ0q85kt16JRJFTquLxbqCSHMj
         mAricIJ/AiOKu/nm4oASPrOD8BHEDsURiDjr0cDLwB7MC1Wdcy7TsHJm4IVJRWfb8GoI
         jMOQ==
X-Forwarded-Encrypted: i=1; AL+hErHA9/kEcT+4jYf77YjnK/H6dmDMvLDzYAb5vP7hPnAuKAjOFKgR8m152zoNZHGU58u0+7nF5p1hxS0t5/6w@vger.kernel.org
X-Gm-Message-State: APuU4Z+Zf4fHeovwGrtoK6fJpbkPJl0Pc4PkX/r0auuH+2Re5y5q9Bdo
	cBEuaV43Y1gXIx0PtrnEIjE7Qwz8R5t5juuVaT98VK9nTnLER/kViGZ8u0pG8ltBF5PuS2/TTfI
	4RpfzrjC9qVSza3XZdRXmk2hc7k2KVeiMsV803pO52YZjkjnvKtGDtyYoSQeIQAs55ZZo
X-Gm-Gg: AZFdTZeuCg608PxmHveyD/tfZ9QuPEQXLSJDHMThgtpR39ZGDub6Bm0QnyjOhwZy7i9
	s2HW5kufkakSVN8AZxreu/iBq/wocu1hBF+1NbwYgNLgkkUhEiJmtkRMoHn+tglZWeLX2EJBTt/
	NefBuqJhzEdT9ZPav/2IkKrqicaB/Pa5gPSFDe7y+WRYO1iXg+V/4nMI0kXmYN3IyJz++OetEQ4
	bKRaYjuGkMJKatAn8lzT6UyhXcIeZ4q6mzovbUavPu4Yh6kcKdMvhasvBAlgykOMGFUQf7YKJx4
	RCaogvbjjcoPYBBhYxTnpvt3kOVgBvvMfnigWS1vVWaJhArMsuYeu3MnGNLy+BX5nQlCkI0ZJ8U
	IB9/Bqy+PGN2jJ87OZLaCKpapdxY6BGHGSCKqBbpqZQsNOJEMk+lHedtM1alvadaWGuzgGTquHa
	tbwq6gnGee
X-Received: by 2002:a05:7300:8815:b0:387:2030:3894 with SMTP id 5a478bee46e88-3872030390cmr22520eec.35.1796074292574;
        Mon, 30 Nov 2026 13:31:32 -0800 (PST)
X-Received: by 2002:a05:7300:8815:b0:387:2030:3894 with SMTP id 5a478bee46e88-3872030390cmr22481eec.35.1796074291878;
        Mon, 30 Nov 2026 13:31:31 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:31 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:38 +0530
Subject: [PATCH v4 5/5] ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible
 support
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
Message-Id: <20261201-shikra-machine-v4-5-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=3030;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=ZmlJwS9ilDQnfDrSaxPImRXHQatuV73H0H34aW3b8Kw=;
 b=5jrjCnl5Czm3ZnWZMtqJtWB0bkaabhdd4Ch7Ut56k+daamKb1F5fF/PKFYYUKN1TzsLUHpRzY
 1XzAS9KCmAaCYMgAzJFMjHPwU1MhPw7pcV214MO8cvp4x1fVwBGDynt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9ZJ2g+B5hyzq
 dxDPOM3cNdAggP51exLu4xBwd3UhNztKSBfPaoSHZOOiaT6aTACb5oCuRRjPgOt9HaZa00m99Ni
 5X5kX5LDIROfdDDYaAJtTbWbjHSCdBg=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0deb35 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=fMRYn1g1GmHmK2_E4s8A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX3IoLoPj54g1M
 LbI5rR3PgSkIgNyngV3WKElur+KHbm6B77jVRxiSElsP9tM+kGrDwGGtw78KD/GqI0QCGk0V7Fu
 +iwJYdwJDu4S/p9WfhTjcSaolBsCFeqAoymekbckAokGunx0pjNxVaUyni24rmpWrOnUabRWk9I
 2aOO0J4nf/XIWb8xqZQtcTQBHeO9TLPbDo6ZQBbB+n/12gGbwcNPRb/eICVpmSd+bgWQYs4rR8j
 DRjjz/ERxzQp2t8/YnKeeYnyFz2K58E7rJv5Mhi6bpP0P8mtzOCeNiB31gFMV55KuWDHSaxIbDR
 nLmSpgq8DQY+RwJKl/DIQJ967tcykEQ9f0q5622d49l8sgrn75s/qx7eYmw0NfP7nUzP99NRwKA
 6mjVwcbis1u8rj42lva7HC4s1d3MmxKeDVs0tCimyEb1Pu4/DuLMH4Wwo2co0Zo12AwcCCoMkZQ
 yrAL3kPN+fZVCcHDIzw==
X-Proofpoint-GUID: SDZapGip-00gOfdIOu3_8Rdz7lAHf7VK
X-Proofpoint-ORIG-GUID: SDZapGip-00gOfdIOu3_8Rdz7lAHf7VK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add machine driver support for the Qualcomm Shikra IQS EVK board. The
Shikra IQS platform uses a third-party MAX98091 codec with modem-DSP
support.

IQS requires board-level DAPM widgets and pin-switch kcontrols because
the MAX98091 codec driver does not expose its own endpoint topology,
unlike the Qualcomm WSA885x/Rouleur codecs used on the CQM/CQS
variants.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 43e6c3e882aa..1920033314a3 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -45,6 +45,7 @@ static struct snd_soc_dapm_widget sc8280xp_dapm_widgets[] = {
 static const struct snd_kcontrol_new max98090_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Headset Mic12"),
 	SOC_DAPM_PIN_SWITCH("Headphone"),
+	SOC_DAPM_PIN_SWITCH("Headset Mic34"),
 	SOC_DAPM_PIN_SWITCH("Headset Mic56"),
 	SOC_DAPM_PIN_SWITCH("Speaker"),
 	SOC_DAPM_PIN_SWITCH("Receiver"),
@@ -56,6 +57,7 @@ static const struct snd_soc_dapm_widget max98090_dapm_widgets[] = {
 	SND_SOC_DAPM_MIC("Mic Jack", NULL),
 	SND_SOC_DAPM_HP("Headphone", NULL),
 	SND_SOC_DAPM_MIC("Headset Mic12", NULL),
+	SND_SOC_DAPM_MIC("Headset Mic34", NULL),
 	SND_SOC_DAPM_MIC("Headset Mic56", NULL),
 	SND_SOC_DAPM_MIC("Int Mic", NULL),
 	SND_SOC_DAPM_SPK("Receiver", NULL),
@@ -761,6 +763,26 @@ static const struct qcom_snd_soc_common shikra_cqs_priv_data = {
 	),
 };
 
+static const struct qcom_snd_soc_common shikra_iqs_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = max98090_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(max98090_dapm_widgets),
+	.controls = max98090_controls,
+	.num_controls = ARRAY_SIZE(max98090_controls),
+	.codec_dai_fmt = SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_BC_FC,
+	SC8280XP_DAI_DATA({
+			.id = AIF_MI2S_RX_0,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+			.jack_setup = SC8280XP_JACK_SETUP_CODEC,
+		}, {
+			.id = AIF_MI2S_TX_0,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -832,6 +854,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
+	{ .compatible = "qcom,shikra-iqs-sndcard", .data = &shikra_iqs_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

