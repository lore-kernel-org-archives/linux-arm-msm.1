Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307784;
	b=w5g+zmBCPYNFLPF6PraN5Bp/PmrceeD3FVsufGpzLnpfBQPlEJNn1VttboG5A8L4Mzx1
	 Qs7LoyFDkxL6q1cyny4f8XtxtiQgDR2ZqxVP5VOj3D+I2eFjwJ05/wIzBuOMEmV2JGt28
	 giMB4eRbqoBet/TMgv2Zl1K6iliKDGlgGnkYKBbJzcyLfdMFdIVVEeC1Zv9txs3l6ActG
	 BDJTsdS2l7nwlqQOCjiD/+OsMFRItVTn3eHfD1CeEXwf9qrIxc7y0Yt7d47W90v1OW13m
	 3NSlps68TUp4iF0UFOGhWC9japjDIErgOoPqskXKB+yPEB67Ebcz7eYfZ03W8+xJynw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=;
	b=m6wDkSZkEYm9m1seSyfoTi90M6G9xc8rGbTkGHCewc8Wm5H3+HtO06ohxTed8gFHzBOq
	 qKMhkXTG+A5CQ/g35xxBzts5XZxirKBIlHnTgc2nbXn/ZNkYAN/UXvmcIc8QyzF5VPDEM
	 XkwIVfxpgLqGR1n0jgT6LVwKiwaEvcDqy7MgCSUdVmns0bXU0Ui4lQHTQo3be/sAJTlC5
	 2b0iI2+4vdJ5L1sGNuKdgjrioCCAhj3hVGlofdXf/SxqSukoz7de0QcBQIfSO9EQbCydR
	 VC+pAqQYMrbg0FoA9Y3nTJdMew88bmUBPXELfDBrTEH7oOc9AbKrCDGqomIVg2HUPfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=coXzPp8f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDT2rT69;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1759606A689
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1759606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=coXzPp8f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDT2rT69
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAnjp309808
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:23:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=; b=coXzPp8fnhhV/vHa
	diDSAWh1qPD90PsCGdbqACSz4KC7zXQc/lCnnBfQeRva60SN6A5r21dD5LaNXUbT
	yR/dvBBDOtKN4W3ZDwL0bv3qRj5GQdi1YdI+/alBEieQSzGe/APsY470sT6IkmH3
	vbt2mgm5O0jP80zBBqV/QKBmFucxQWMkySrInReUvqPoQcFvEWjxwJmMGgwg8X/z
	ewtLsfyNNgrvaKDHoo2Wvq5Wnt1a0aLD2jci2bnhQcRp1Gzl22KR7UJXwQxtyboX
	lSyWqpUdf9O4+Hh78zpwlo8L59gtLZvDXaV2jAL6Ml/Xejey+XPJxmTC4pQnLQdF
	vlewlw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hxmc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:23:02 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f014b11ce0so16646e0c.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796307782; x=1796912582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=;
        b=UDT2rT69KnZ5wNMMwSlb4ra5ovB+Y83gdUrYUiLB7swZToi8dPeY7WXluIe6wSAtYJ
         YdzyhVkAPeuKYVWum961Yk4jJ52ZtZaYClP6DxiGw6lx9W3sb0IutvUxpRLI4kI8hI17
         6owjFaCVF2sNX22swXaFf7hK+JW0W55gD5V0uoNhGqH+B0o3t0Fr6FjDa1vdpEtBb7Bo
         DnnMdN9PW+P3FbY7dzLjFqaR/iFizPGKS7x7CbCboJ/f/zZ2ItlPN6NleNC5M12Gdpw/
         Z4qz011MMi1X0GAIdjHuMhI0GEV9v04FnCwTa4yIsCyCa+/vWPHsAlBv0CjIoegcNBTM
         CPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307782; x=1796912582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiInUK98euHI0juliact/vqV0wSScH6EncKITjP2QgY=;
        b=jJcWBgyxQNp5Ip11Cbha6dvc6aMvFdV8aKBwI7KiypqryvoSOXlfcnlx/qu9DNRMKx
         5ynNsv/l79Ug0jDEm8WFBK71Wm6nhsNX+5tbNvewu9jzzHd3qHCsX7iL3NQs/5g2/p/o
         +IFZR9V2UTLFpwKvoWIMiOnYAd3bJ74I6u8w2nxnYjJpnvf24XoIMgs7Eslw91Rmss0E
         Ivs2tuaB0REYcumoXutWf+AA7kGiVsjQ3GCMY4y7aGXqNFaJGxKfEICY5FdFeJA48U8c
         nHePgy3Q8sd0WNIr4JA5d1ZAs1VIzfgaHcNAHYVkYpsd75TQxlo+WA9m18eNHklAKCHa
         k81w==
X-Forwarded-Encrypted: i=1; AL+hErE03OyR0rY24/b11Xssncw4dMSRVADUymOpaJc2/DWo7UjQjmSXlE4TvDsTs45hIrVx1qQPCjuEZPG+LwLP@vger.kernel.org
X-Gm-Message-State: APuU4Z9EN0aqMWwkr7ut5Goz3EAe6W3fOLs9oujcXEXjWgrBFy7/kL0E
	iLbtn9/4escVi3uHkLRdyQ6V4Lm47wamGV9Vr8VGBo6C9eMjiDJUicsggSUzfpS7poTbpvLt1WD
	0dqOUdkJbaJjwIVJiKxg0chd1gKm0468hetVDpGZ8DjMgFaW6UFd2+M3JV6p62FdeIKDj
X-Gm-Gg: AZFdTZeCiVvPL8SyOZU3/VJyRY/K46syomJdva1E+HkVdm/J6VV5cyhmW2uKEQ4vDy2
	IDoTQZy6jhcvMifATH9EUcddXfSOSolrDIDl0X7rLa0qPqF9Gve9st4nk/zLyPTTrUCerLaFqjG
	4vUarTVqf3lWC03kR+uz0GW2MdMBV135mVpAfoTMcfb38+EOrJ6aejjcKW+yf3AXUD2k+Ms5per
	dq2c/t5YPQ+lIUeOL1aFPZ7l2AHceQb/8rL0cz72wqbsd1KLDbWid+7ASWBk87S+uYPyfitaHG0
	VMaSbw5tIGKpxYr/e8hCykh2HErtAVarFgFSyMBTahqv2rKG8TEdRickblGhsdrAcuGVIVAhX/A
	ti6in07JFxvSayVA5UMbzVb2xUrlnglmhStAZc8G1+7Wh3RrRf5jMVG4aLF+KkH2gJuwC0g==
X-Received: by 2002:a05:6122:5313:b0:5ce:bde0:9b53 with SMTP id 71dfb90a1353d-5f00f8d30eemr1460516e0c.3.1796307781915;
        Thu, 03 Dec 2026 06:23:01 -0800 (PST)
X-Received: by 2002:a05:6122:5313:b0:5ce:bde0:9b53 with SMTP id 71dfb90a1353d-5f00f8d30eemr1460451e0c.3.1796307781427;
        Thu, 03 Dec 2026 06:23:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9395sm814319966b.17.2026.12.03.06.22.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:23:00 -0800 (PST)
Message-ID: <61e1da81-beee-46ad-a022-c7be3b47fd13@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:22:58 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: use polling mode for SCMI
 transfers
To: Jesse Casco <jesse.casco@gmail.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sudeep Holla <sudeep.holla@arm.com>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260808172211.137577-1-jesse.casco@gmail.com>
 <642652c2-af5d-446c-ac1a-8099639c2588@oss.qualcomm.com>
 <CAEaxeoQUZKnCQPG_W0B77gB2VfC__-t7ZxY0mkVsqm1Q9pk6hw@mail.gmail.com>
 <20261110200511.71673-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261110200511.71673-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b117b46 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=atFH2o6gbl13hqFjhR0A:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX92xYwEuzZKay
 Qk/7Gj0TLOqKOBfc3t2dX8i3P/yEzENza4c4MbaTftyJqdi4CM0lfR43TPyezVbBdqa1ITQp4SJ
 7iW8DPQkSShphs5BVy7cpvfvlydWOMDDhkPhj+moH21GpzUMDr7s4bMS+i++LdFxyK9yqCo18j4
 9BSTjPEanxohiGWTW//H6JyGnhMDe26J1XKoNgpY+rBEXKCeRwVt+OnDnF8C4Thb8oMQ8jwXT4G
 LPSEDcNTM563YzryH/fqEsWSQzrepQTgp8z0WVPTg/6L903E+ImExI9vOl8JEKcTlf+3J2HRFvQ
 a5EMLA8lRXBZBwD5264ynU5kMfgHrpDpUKfMMpgzlJDImMDg9rQHD+c6trXuVFQZ1t6HDFb9Dl4
 T1jtV3keNMqgi77uj1teVR23KF5+3fJerffNq7wd5nVwHpwpnfZHAxp2Hqx/DkRq0R18M5b6jqS
 XJiNPsSRi2Wk9Fzu0Og==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX3RXFza2M1y34
 9S0drHSbdOVXeE4f9I7yNbnBObc+XyUIMGBFhl5Q9MehXGL9JXCNnfOVxGdwI2KorAkNmFUUp75
 cwbKmJ4xDpUoD848vNfgQls6KTVrhbQ=
X-Proofpoint-ORIG-GUID: _zUU_2-LGuQQJN25jCghkgPz4w5InCpl
X-Proofpoint-GUID: _zUU_2-LGuQQJN25jCghkgPz4w5InCpl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 11/10/26 9:05 PM, Jesse Casco wrote:
> Hi Konrad, Sibi,
> 
> I tracked down the timing issue on the ASUS Zenbook A16 (7.4-rc1 based,
> arm,no-completion-irq removed). It depends on whether PSCI cpuidle is
> already running when SCMI sends its first PERF (0x13) message:
> 
> - CPUCP_MBOX=y: first PERF message at 0.37 s, before cpuidle starts.
>   PERF works for the whole boot, cpuidle included.
> - CPUCP_MBOX=m (arm64 defconfig): first PERF message at 1.1-1.4 s,
>   after cpuidle starts. No PERF reply ever gets a doorbell, so
>   scmi-cpufreq and scmi-perf-domain fail with -110. BASE replies still
>   ring.
> - CPUCP_MBOX=m with cpuidle.off=1: PERF works.
> 
> In the failing case the firmware still writes the PERF replies (the
> same request through SCMI RAW message_poll returns status 0), but
> RX_MBOX_STAT never gets a bit, with EN=0x3 and MAP=~0, the same as in
> the working case. So it looks like the CPUCP decides at the first PERF
> exchange whether to ring for PERF, rather than a mailbox driver bug.
> 
> Please consider the DT patch withdrawn. Sibi, is this a known CPUCP
> firmware behavior? In the meantime I could send an arm64 defconfig
> change building QCOM_CPUCP_MBOX in, so defconfig kernels get cpufreq on
> this machine, if that's acceptable.

I think we should do that with the commit message sufficiently
documenting the reason

Konrad
