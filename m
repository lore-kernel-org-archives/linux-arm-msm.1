Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136236;
	b=F7Gp+rsfAW8E/NV58v/twy3W+DkI80zUqVDgPxOMwbGeZxvdSSESwHWWsoTtRduU5X2c
	 FJikvztcAlvGcjVzsMKDuvH1WM9GcE2NBdFlWS5Zf51EMxTD7CFXlolznIQ05BvDEF8Ym
	 6SqsCOdFPfB6ktEGkD0CddCv150qlh5Ut633pA724ZkaHQpI8wFkVtPx4TvoTXEywYmrc
	 uW+NKzGF6ZprmU1eT555vFYpa1nRxOVunK1DJD7RzQQGSEpnqi1pOJ8QES8C2Ft/3/az6
	 qgFEPBGNifc5tEtEDlfQ+e4GW6RGgmMNMOup42vf0lpcGbJJENj3cfMu3Ps/OJIuiBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=;
	b=CaW2w1Y5QV8K3TC1loeKW/3ssvPf4mDCsk3AdIgGnPjP0KMOiYa3I34IV7xAgIyZhkpt
	 H3+wGfdFPaVNjVa4AHhx62jYsvV6gDEd6YhJWCz3KlUmYGaAvqxI2VEy4UMxOJPs2Upis
	 aZB1Iky8eO/NjOGSQjmlrPtbhu6NUPeeVoVpimrLnuqJIZyX+Ko1tA2ETXxFB4p8zXJSk
	 uzHkeNzD20+OfF5fkdvPQnvdD5J1+tBgXkEJ/hg12yZ1oPhDXBw1KCCAChEtaTV9pntRd
	 laNAM+mOMwIZFLdOZRxfwzxnM3G+9boYbRNh06qPAJ0Fy4UwGR8dR19BpvkqL6kIkgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCffvHIG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jSEDD8xz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D395A606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D395A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCffvHIG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jSEDD8xz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1McW2654697
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=; b=eCffvHIGdeC34QGx
	yqJgYJaOw/sKQ001ca8fSsU1/H9+SH2T8nDzBcdvFOsmaj/ZZTZPdvqZgZR3zUIo
	6WWlNUOJ3tJOCyrkLK29TJRMJb6xQZyVtp8xuggKjpngnqbpMSVHdDSqTyseMVr0
	5F92AA5ho1Awkw0KdzNuTtNtvQ3fTpuTJPUm6exK/RdSLltYUvT1sXbxnhPlcJGM
	wORCNrMakkGVlIdvxQSK33zZw7cRuAgv765aJpLZ4twLjTsEz63MkCel8cdnu1ze
	7+Bq/ZbGVoz4qDdVc18M//9LNnNGQ5RfDh2kFph3OMf5e5YLPSamQPO5xfcaoBxt
	rIvjGA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62tva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:43:55 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99af36c8b98so203954241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136234; x=1796741034; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=;
        b=jSEDD8xzdR+ZVPG7wW4mMDJ+mEDfglC8OJQIi12SDLB/r3uqAInJWg6/GcpcxiOe+1
         ON7DQBa8GLY62GV7/MgiJDwgCOzK/JoZlXsO2iMOVBVGmOTdSAGys7xLOPxqX9MYDMIJ
         ZMLhi3EW+xuxgXshpZNn2Z/820i2vdeH+rmXhnNaDrgHpn5SDBLwYImUg1EW2mrSb7yP
         BLXgJjdMF0zmSVJKoMlSPpjxJjP6OUbg3E4ou5SvX+4svf8pvWQc96oHQjQl2MXihBis
         dC4GbmZ50BQIpK0rGAQvJAGFBqJ+1qGl14l0PnliePJ+OVsLodkpl+dymsHlJwum5dS7
         0U6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136234; x=1796741034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=;
        b=xDG5v75SkJ8J8I6ZTnf+v2npsUvkvRSE7McGoTKQAouZ/riqwMwflaDl4PW07cBFQa
         yh2R9RfCsyDWvj6GiQ920sDiZuV9JbNJJYYc1N1vstrDM/STJh2V9LWkvgYAS6eUM+2j
         rKE9Iw9nmWljR74eUZTZKiESqHVcBStpyvRJ88dBv5D/c+ggN7lEAzzFX7lwGKi4mpmO
         goOltWCS2ycw5CpGJrHYobG3q/Scx2kzFiD9EPGCmdt0hyl9/COn1h0tTvY+pmFE8CjW
         nabWGJDX4OB9XAgdDj1kNYVKwHQeMopezNCvfTtFzLyXmGYrtH9QE0R5/9LhZXkmztwX
         T16Q==
X-Forwarded-Encrypted: i=1; AL+hErH5V1/VSkeiJC4l89F13gXA53/I9GSwz9dfecKrC+zdMQeJN1y8WjthhQSPJ6jFYz1AcmZb9gmi+dqgPUTx@vger.kernel.org
X-Gm-Message-State: APuU4Z9lLrUBiX1a2zni5e5WyoEpheo0RPXqmC4rbbJ7KlQz0qB2ISkp
	I+hgOeNNBTltJNV0Ve91F7o+Tk12A24frz8R7plhGGPRAnxdbBMzoMICkY7YZNDoDzl5FwB4xxs
	jGO9d5JI6ruNWYz1/ECNPmQM8rmMUkfDSsLhkglWM6W2f6HTWBkGfVW5eloiOkHsDGhgW
X-Gm-Gg: AZFdTZcmPQ7fDIB9q6owMZeKR++YF2cREkT0ncD3bitGmkP4GESE5ebX8K0DKU9+IeN
	rFxF7hD4rlVW955MSZyj8xqbG4P1GBO60N8FmtVUELiuJ2k2boU6xD/kZUc96N8dDqpmZcqsJcH
	s/EAeWaW157T7slooTMLgHHs65+ASwkSvw1n+Vt02k1CFDynz1Dg40Dj1/iA6IwTgwmMw2ZHigU
	WZ134gaIzdE4bigzE+3kUYddwWFGfRgoQmsMsQ+Q4NEqV97KTk0Z+G+BWsM1zV6Nsw3g2NRtodt
	ZNQPQ7M8nHqaFADZkEyv4N8IhHpPW20TyFWdPpV75odaJR9Lv0B+jo064pxVdp06rHN5BSEenIW
	iKMHbWv1k2xK+xWzJL+fQCBN26I6PoEJS5pIjiT7YJuSCcK7vCUFouBVcRTWIiasWfCQH7g==
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr1022490e0c.4.1796136233927;
        Tue, 01 Dec 2026 06:43:53 -0800 (PST)
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr1022444e0c.4.1796136233153;
        Tue, 01 Dec 2026 06:43:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1290340666b.75.2026.12.01.06.43.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:52 -0800 (PST)
Message-ID: <533e9fed-1d9a-4bde-aecd-c44d480191ef@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:51 +0100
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Avoid graceful power down
 when device is disconnected
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        ayiluri.rashmi@oss.qualcomm.com
References: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX2wusBKE3QDR+
 wSF0F4I/e9E3FsVW35yCZ1N5KJiGFW8Flvx3KsP5gTeCPVBDlpaeDu3+lofUmABD35B9+2tlwdK
 7VC316ugn6t1lH1ZyU93YpOdSZ9mcvk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXz2xTSzM+x1bb
 ugo6MYqq7XXMIlItjk3Rugmes5CvozGQ6xnAJdvElr/KBEuhx2IPiel0DNF54hgIKo9M4vvubiZ
 6Jn39z+x/VukYT16DwyfV9cHHLXyMzMRc/8p6CnYDBqtsMcJ5aDzbhUg+UikjVpxm83LpGdkQtr
 nGnzCn8nViawEo24fGoDpLNAIKfqc+VA67ZV0BrhhJ+trgHxBkOzFoZffW21yRVJ0kwP5cIkyRP
 LTgV0pjUtTdQigCnDFnsS+6i4RdBc7603kaSVTqV8nuBhONyt/e3kSzmEsPnSnKpgOs+Y454Bkp
 mHVhECc0KS4Hd2RWpkzO3gWq92j4G8z/dwntTElwsuQfri9AVslb0E06Gm7eCpcLwcd8czZGBmF
 mtBTWdMY2yBug5cyw2bzIuDueTGR/M5YyUaSz9PqbeLlZ/d35I+ngRU3+UZtD4ZRpOUnxqjTLle
 +t7bDCi3oIFKTrq4W6Q==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0edd2b cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=sUfP9uNOrQfIUmVW2YIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: 9a_bDHfpRU2lWmeMS8qqV5rVsCnhpxqA
X-Proofpoint-GUID: 9a_bDHfpRU2lWmeMS8qqV5rVsCnhpxqA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:27 PM, Krishna Chaitanya Chundru wrote:
> When PCIe hotplug is enabled and the link goes down or the device is
> disconnected, the hotplug driver removes the MHI PCI device. During
> remove, MHI currently performs a graceful power down, which involves
> accessing MHI registers. If the PCIe link is already down, these MMIO
> accesses trigger AER completion timeout errors and flood dmesg.
> 
> Avoid this by performing a non‑graceful MHI power down when the PCI
> device is marked as disconnected. This prevents MHI BAR accesses after
> link loss and avoids spurious AER errors during device removal, while
> preserving the existing graceful shutdown path for normal remove
> scenarios.
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
> index ca9ef4aaa014..6db7fd2bed7d 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -1512,7 +1512,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
>  	cancel_work_sync(&mhi_pdev->recovery_work);
>  
>  	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
> -		mhi_power_down(mhi_cntrl, true);
> +		mhi_power_down(mhi_cntrl, pci_dev_is_disconnected(pdev) ? false : true);

"!pci_dev_is_disconnected(pdev)"

Konrad
