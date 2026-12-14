Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248126;
	b=zI3YQLF1N6vtWyAmhCHXzjpSkx8kXQdKkmRhzB5NO/N1zLVErwEXPptzOM8DviKjArF3
	 tpoOYzs40rPrV33MxxIctxATVbtnIAGWe08vgNAcM4ZWU8GDXXtkjKzXhEtCFSXpOYxHq
	 WPtHE3gj7BVy85oCo1+ZYLFJ4GDEbbBtRAPA+k0TsEZuteRY72J/MXvp5agKWJUIxpxlk
	 B/8Kol7LtCoiWF6ClLGWEm1S1PDXtBFIAyeDG1OD3F8itYft1yFoJGUOzjOUsDSBNXl07
	 R436BtgGkPXiiZW5Zzh3loqtBQDP3IDVnu6ivc5FXwOqfcEcCeWCFw3DpDKLsy35DNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
	b=o9LPGyeEn4YZh1vUQ13BtFVDL89kXjWlqDJV2V3rJQzn2rCSccAiTuEP2k42AKNHpFVU
	 FiYkMd0MrFkZEUr0958wNltzjOkAMBlbvRazO/IBL2hMLeYaXy3oJiSjHRRR5BADVAtds
	 u/ArA+GO2xygze3f6q2aQ+gAn0o7g46EflkcQ3e5p5ydmyL7lzMQvKbLE7ny8bf/AFbIg
	 q+ZrAzGe3EXhzl2Q6yY6lptjQg5ieIOnEKsfAdK1vbskGJei3HjGbyGkxXWUxugsSi0QV
	 8comN1hxJiTX994zhWWjqqvtfphDrkbDKOkgf/4Zxv+L7NtWei0megnk/QZFc36cUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvcFOOcj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NirYMlTZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896A7606A698
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896A7606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvcFOOcj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NirYMlTZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLJh1995038
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=; b=kvcFOOcjQOXihgdg
	vYvD2Ktn4qAIK9NZMDtcAOjBu6DKmtEgSt2MtE8QOf2VLNYHH0x2m3hsLeBerkOD
	r/8+mI2CTsgyyHTQuVpC2oXrmiQL4BmgxRdLaa6hRRBZHyQTWN44QrEbFxK/YaHo
	PTGmSejoTeQmPqzlPKinMLmt3lW/36+PngmjAo7fJmSVAm7kx244vY0riq3PiORx
	p5uAFSRqw2vyiW406oXY4yGmoSs3Vs9Xkv0vqIy+Hv2jbvbc2YsDZKAcymY6Y9YK
	8QWbyC55YU5WXBsvu6k1NJZBIyFdFWm61qkEQbu8RbcHT0kBitxJBGgCDm38aQ6i
	u1xRdA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0sqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:35:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so5668721cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:35:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248124; x=1797852924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
        b=NirYMlTZcc8e9Spt6B3s1MKphK6EhJSVdcUA3NK8OxcVzESdPWsITFZSyPL3a+coQ6
         2MqxKnBaVrqZQgk9jHPDfqdZmq9jJQNZn/fOaliYEMu+l43ok45/9s3DkDk94CDtIONj
         Kn1XXc4MPpkVQurSO9gLKRYbGA8hZShlmmrblyPgrI4WXVhYCKgzdf+Q59fyNkcnMYIm
         BmfikiEWU/k8ecfjnIjNsoXVDfJVNEh++nQpyv/WKNKzqvwP1JPNq2t8RCNbsjwexEuP
         joisjp2EM2jx2A1Sdf1+K08xjPYw6PjbXb1bYTMCHAFiOBRG05LewekGfiITWotJBxSf
         l3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248124; x=1797852924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouooEk3Tdo8nZFy/g13zhB7OlU8tPG9f02NR+WimMa4=;
        b=wJgtFZh1ff6QwS7gz6cRzLRaRkN5Lm6nDElLkH7szLx0700aOrU1CHvLO9ynr61vxV
         gqsuLQCObu1F6gf6EU8HPjvoJCMSyTr3DzaI1yjg8egG8Te8YfJs6xWG0L7w7A2I7Xq3
         N7iZPLWDXEpllFr+OBHRuNp3aBWtzlqqFDh+soGDMhB3HLTc5f2Mxe91TsKlSbLOwXn7
         P4sdgyhvjKzcPPKfmYWMj62b5NZ69nIaZXM+86Xezx8Uo0Y1UMGwcS9e0cVrJ8/CbCVY
         VZN6FKnFxMIM2sowhKfc8SQ0gDBjDDi7iakzQ5fwZnJ+cick2r/FESAeg8Z0YjXrNY12
         Yd9g==
X-Forwarded-Encrypted: i=1; AL+hErFBEvyG/J2Llp0NgHzoMy7tRI+c+SKMLVtWvO+hjT/MHJLrT5RWc+HeodjDy3tz8Zs1v1FTw5wb7zRuSJYp@vger.kernel.org
X-Gm-Message-State: APuU4Z9DJyTcDXFArxcyuQpUb9aN+rPFBRUxAd8QFvrQFUBHvC4lSTM6
	COCplkXS0TxATY0z363rMMz70A7on6JTOpzVtmsDPEUaJV2TJJYgZFPVIkRxL/ARyXFtba7lCIo
	zAHMoxffgYbwFer2ZyD9a6iXo8428DFfhjT02uVpVu13nLD/AsRxmJ5oBfGlTV7f8efLc
X-Gm-Gg: AZFdTZfwMinFp2N1VoIqlamFMuJPVNVK6ymwA/Y2JtttdIXQTpeJuW248LPcinjk/A0
	XMoD0f6WaxbSN0TM3SEZc/3vivOLbVI7fKIzwCiGjp4IUXgJSwrMNWfTjsxEle1/PCPIU/vcXbp
	AtBivgd90FmV25vxYIgpXTqNKaHmtEpRc/8ofXjNOcHp1m2GDbfxjqXAqL3fGBDw0fmDv5pJ/cL
	QV0luUifGYhPAXl2314rteh/qv2YX5gP9EgVaXC8+35LkB+1s2AZEAVezghmBed1n5OuL1dOKd3
	cpYI+rsyuCx/JgG58RK5GMknUCSjQMbh4/JzaY6Ldgz7mOnipkv4Gdnu87xyy/nfZWSG6F4PhMy
	RdLaNxNIq1j1K3BBQ9L4FJohxU/G2dqMmat4N7wVpKqoPN/nzIyshPDRzpi7LDKyw/j/MA6U=
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr18404041cf.4.1797248123730;
        Mon, 14 Dec 2026 03:35:23 -0800 (PST)
X-Received: by 2002:a05:622a:a8c3:20b0:55e:d23e:834f with SMTP id d75a77b69052e-560279ec443mr18403601cf.4.1797248123128;
        Mon, 14 Dec 2026 03:35:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm172065266b.52.2026.12.14.03.35.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:35:22 -0800 (PST)
Message-ID: <f6f805e0-26b8-4cac-8d43-073100a8e59c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:35:20 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] i2c: qcom-geni: Add shutdown callback to quiesce
 hardware on reboot
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-0-d3011344fee8@oss.qualcomm.com>
 <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-1-d3011344fee8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-add-shutdown-and-panic-notifier-for-i2c-v2-1-d3011344fee8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ih-ab8G2aNReRuDYVk-4wbA70iLfrN4G
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd47c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KmKRiZ1fNQjtqsdnpMcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Ih-ab8G2aNReRuDYVk-4wbA70iLfrN4G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX18Vr8QPQAER9
 GebtLVnVTRKuUZKmd5OZbLl9pylZiJoZa/obV5URPREb11FvbjjVSo/wvqera7ckP7bS8T+OZAO
 RLYPbLeXJ2MuBaiyaAJY4LE6p3QCguMvjLI7tWy+H3En//9Jjkp7oK6Ka1jddLMf06phmY84c00
 mQ9GpFLSd14PGZGqA9odSmChjAb1w9yn2oQhCZg/7A0NpkXxJGqbZ0vOHmULMIzTnsZkFXAiGUx
 A01EqBToXEtxF94ZghyIsNusd/Kgakzb5jdPI40PglvDDyLElM03k85+5ieZxh4HkD+EJlATDm6
 0GLzNieH4rdGzd3D03McbECXBCRjdR6vzOjgTKSIvdsSI6+a/MsqAVAU5X1HFDdtSOgYo2pgLI5
 ebM7+1gIzK+ay4duO7wopjG4wMTmsgn6eEb2xBNK5CxP87FGiTB48ru6O0yPvUheDS6Rt37x7Lj
 XICaCHzHfoLlDdX3uCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX4LVGK5xHXJJl
 d28MjGVZSfR6wSdww/0KZzXITd27kP/N2V17Yi96YY13QSXOoLkFx5+LW/By+RnlfmnBPYKP07Y
 SUdsNkL0yV/bKiOPUHHUBPLAM9Nl0sg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

On 11/6/26 3:29 PM, Praveen Talari wrote:
> During system reboot, an active I2C transfer can leave the GENI Serial
> Engine in an indeterminate state. On VM-based platforms, if a DMA
> transfer is in progress when the VM is shut down, the SMMU can raise
> context faults as the DMA engine continues to access IOVAs that have
> already been invalidated during VM teardown.

[...]



> +	if (!(readl_relaxed(base + SE_GENI_STATUS) & M_GENI_CMD_ACTIVE))
> +		return;
> +
> +	geni_se_cancel_m_cmd(&gi2c->se);
> +
> +	if (!readl_poll_timeout_atomic(base + SE_GENI_M_IRQ_STATUS, val,
> +				       val & M_CMD_CANCEL_EN, 10, 200000)) {
> +		writel_relaxed(M_CMD_CANCEL_EN, base + SE_GENI_M_IRQ_CLEAR);
> +		return;
> +	}
> +
> +	geni_se_abort_m_cmd(&gi2c->se);
> +
> +	if (!readl_poll_timeout_atomic(base + SE_GENI_M_IRQ_STATUS, val,
> +				       val & M_CMD_ABORT_EN, 10, 200000))
> +		writel_relaxed(M_CMD_ABORT_EN, base + SE_GENI_M_IRQ_CLEAR);
> +
> +	if (readl_relaxed(base + SE_GENI_DMA_MODE_EN)) {
> +		writel_relaxed(1, base + SE_DMA_TX_FSM_RST);
> +		ret = readl_poll_timeout_atomic(base + SE_DMA_TX_IRQ_STAT, val,
> +						val & TX_RESET_DONE, 10, 50000);
> +		if (ret)
> +			dev_err(gi2c->se.dev, "Timeout resetting TX DMA FSM\n");
> +		writel_relaxed(val, base + SE_DMA_TX_IRQ_CLR);
> +
> +		writel_relaxed(1, base + SE_DMA_RX_FSM_RST);
> +		ret = readl_poll_timeout_atomic(base + SE_DMA_RX_IRQ_STAT, val,
> +						val & RX_RESET_DONE, 10, 50000);
> +		if (ret)
> +			dev_err(gi2c->se.dev, "Timeout resetting RX DMA FSM\n");
> +		writel_relaxed(val, base + SE_DMA_RX_IRQ_CLR);
> +	}

We already have some helpers like geni_i2c_rx_fsm_rst(),
geni_i2c_tx_fsm_rst() and geni_i2c_cancel_xfer() that do this.
Interrupts should still be on at this point so their
completions should fire normally

Konrad
