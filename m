Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116671;
	b=yvYrY5lGRSBpSSlm2d+g8bIe7NE5pRRa7vzZvll7sN/GHitkDkDK5sOHVCyLyJ7DCIz6
	 7uiPEPtCGFKvll+e73c/IZ0EubmkYf/+K6OrsAFQIJ5j/DlCbPeh57LAk1xT7ThAN4nCc
	 6L2PP6UIT9fF0JIMgN4hkJrMgiHipjYQjajdYq0luDMGwNexR3ZL/XVPS2O0eOZY7prUC
	 6I614S21npl5pz/zWm27/abSj+K/PetuHRk1Tln4ftNJYcHzu0loVJjbg0azL2K6XboOu
	 jK3T0wQQ1J0+glJNJUGvllSGk6AEN43RZONL5ATNZ24OmkIYWtRmN8jWx5Tteh7scgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=;
	b=f7UboGPxKta6SgHRNvLwVdxyBWT7G56epWRTXqwtpOWKIl7NEgS9vSTgDfJ8ea7ariFP
	 IJhSBonQERfbkha+AM66ITY7R2Twei6bgqx/Gfh62JNOJl8leZJ6dSS+Y4PO99aYLMUF4
	 d64axzCvXnSoF7P3QKylTL0Y+GdwQbu0KHyO4afW3vAfMyUUMi3gzGyYNBWNw7Brcq+ue
	 cz2sAIcvK3+ZlY1Jr78Fp63J8N8irkUwBsK4x4PGqqheyexP29hyUsYjt2uG/V3DvDdP2
	 nR5G3GLvavzC4yNZ+JCrgyWJRcVBjVsZ/E7OjfqEKZeNTC+azBRntgbW0uZgrClj7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDvRzk8j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfcQeqwv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4974606A6B4
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4974606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDvRzk8j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfcQeqwv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18EtxG305515
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:17:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=; b=UDvRzk8jVSpE42Qv
	K45rtVC+EI9WplFkiRe30h6WvyqvLqZWKbBlMM6z42L9FX7Wc+MFdL97/r3FyBY5
	kCiDHTtvtv7ks0WcIkAKJ9X5XXvEPVffxvmcy/3c9VhwCMDXySxpa3Ma2dHj3dXI
	d7pjUO9np649gk6E2E961E3I/hw+8QSTvxWZpDOetHTzPOOidS6mOhKM60vZJT6R
	w3P8uZePkJPAVx6TmImH7q8kmI4K6VtTci/NTpE3+J8/I2EVtRR+xrWpj3LdlIac
	+H6WHDmc9Z5W6H1PmV0KBpyHq5miBCNNHedfg0z5qW8YVB9cKLrkuB1znqW0tNEF
	swrlVA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbjfm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:17:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3960dca5so96943985a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116669; x=1796721469; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=;
        b=VfcQeqwv4jsZyBIDWyOEL3LqAElQHBBomhWhK7hMU0UpyHn/H1tKIh3vhuhn7ZbduN
         aklVrjUvJkAFcSay0l0/0ita4Qhx5+vOLRJB4ufaqt0FIn7KfKvlIAsTTw2z7qtwCXDG
         tPBu2DvKnsM6ryCLUvgC5Rh9QwptNirM6lJYAzUO4c1dTfx4JV4uckZOCzXkxIvm9P6I
         HKdyGSu+sSDVI3Djuyo1tPVrGriQXWRm/lUFtSKlEnzwnRXE4areEPVwlzdTzSjnMrKU
         ZHpEJOobk1EZCs7S4H60VH2KWIcbFe+yHYLN/bJtUUChQx7VGy73XuJIobENB0+xccxN
         KnVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116669; x=1796721469;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISNqVXqqtlkzq7F3oKmpI/R/bGj7IfOk9GARvTDiGJo=;
        b=retLzX6CBIue98dAPDDyma+OmSQ+rGNdX823UzadWFIIdl8xC9fjTgLikIWi0U/1lu
         DXhvn3eNXKKM89uPzA/w2RX/boIMPPUg452LhUHCqrnq3Sv6paiZtzyjWMhUl2fHFrGc
         /0RC3zeTKBFh17CgOREa/xdUbKLRFXokjqmzcAV4xMfnMpgVIZ3LM7AArKpa2zeXtHai
         JAv55wHD20Mb7/M0+GbqFyeGJJIxT4205rw9cex0YOOiPXPN9iGu2pkGzKe2xox6ejK+
         n17s4gdJ6lNOhe2bNsogyRq80JqM6Z8D1Oy3O4+JTxE18QJlFnG/qdxgxyJoV6R74T3k
         kyKw==
X-Forwarded-Encrypted: i=1; AL+hErHD9PnImtHOVpz4RqW+WpAuH1X4nWcpcIa8Y7PwW+WGgrzbYUNUCJZNuoTfeqQFNBj264iqYOm+fqNiLzc5@vger.kernel.org
X-Gm-Message-State: APuU4Z83mBbX5LQmTbvGCDYOXG6nlQWPE7qQV6djSa4lsxr4ESd1OYmJ
	iD2iYuC0jNHIwE/FOXz1wouTyCQQO7BKtXJc5LArfhFRCL34csk4YPUFGY6wpUNn/k7Z/Zn737U
	18Kpk1jVk6J6oWwWZ1Za+OWeZvWYR6C1UPsmxo4Eh1nRf9Mc79DcUm18MPcBcIm5jzCOR
X-Gm-Gg: AZFdTZeTIDfH8R5hIOHHexPLqUZDp6Skxdo1Zlv6UKilnEQS+NC0X0ZehyZptMhvBAp
	QtBXPB4spw9jmRNoPNx+bwuHXGVlFHVx2tQa5S7MaLXKHPoiuExPWOYPsy9ltru/EDb7KmwnD7H
	Vfo4dPy30s7SqzkasUtj+sNfMxETc6z7Ypw/SHeSxSn6GecZVPRdXUDWIJebVZv6dZKIjZBg4O3
	yIKkY7lrOhiz2O5AQm0cvhoSbszHLzBhjfUJNBTdmHEJtgJzyXQghZdGIFpTvNHHHhgnITerPR5
	kZQvlWLZAGiSBiXEzXUYXTGJs1fNYeOVkiWP+5uXNUeoMNT7ksPuyEprgtlyxLVjMrrGu1Yawmm
	rvQ32hkd2qxbx05qHnfFGY8VF5hh0/87Pm5Knk6yK2OpM0Wl7eHQoZ7ZbPhDMk6raX1yoLg==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr6429597285a.6.1796116668704;
        Tue, 01 Dec 2026 01:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr6429593285a.6.1796116668163;
        Tue, 01 Dec 2026 01:17:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm257347766b.32.2026.12.01.01.17.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:17:47 -0800 (PST)
Message-ID: <103dd8fa-5353-4ec0-82ec-8b63e2dae2d7@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:17:45 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Return an error when mapping
 an MPSS segment fails
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: srini@kernel.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261201060041.1519883-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201060041.1519883-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e90bd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=PQhxgeTYNpIBcaraJUMA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX/S0Qc4gkEZye
 2uL8JZbBMcEMXAiaba0PL/0TIJePq/JRNXwMGk6Xf8Jc7z2aAl89l0+PsA9uETk63RX13Ivbf3U
 21dTFdViwdG9/OUrA06COAdu23FSndE=
X-Proofpoint-GUID: EVw9vGFEYsORbmCwwJjuUtVgM9p2temy
X-Proofpoint-ORIG-GUID: EVw9vGFEYsORbmCwwJjuUtVgM9p2temy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX8vS1qNOMZzq4
 fEr5M2H+/ii6gumS0EP7sHGsLSv27PtbjgJS/mgBSNbTUQNqZS4t63vIASEtMYuDKsrmJ6lTr04
 cnsjUdnA9TiY0j+bsKapcHNEHuKVI1MmiNvSaXewREofy7L4KhRgR2KzdigvrEsQXEUuiK48fJE
 Poq8sEI/4WCYhKuCKuMhDAkejm/VBaAGejzScytd7ZkVpiLeG4sfG9a8+WyWrCM6SOSzN89E4RN
 8LiMJEkCcf1MAZadN5aloKadeI7LTTItcwQsNyD359fvjfnOhO535l7Bjdw4e5auonUqBIC1/02
 MliPt2tji8vA2defeHOuV25Ma3RJiZatUPaMXxDpLEGSVnb9g2h67C7/DLStevjsOg5by8OgZJW
 LmS7sV3ph82BS/Qlwc6rIHCm4MuHA/UXyu5NgXwkPFkAgpoPr4a6eJRE99s43dc3Mfue0l9GeRJ
 5gVdEBSpMFDv+dRXfTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010036

On 12/1/26 7:00 AM, Gopikrishna Garmidi wrote:
> If memremap() fails in q6v5_mpss_load(), the error path jumps to
> release_firmware without setting ret. At that point ret still holds 0
> from the earlier memory ownership transfer, or a non-negative status
> read back from the previous segment, and the function returns
> "ret < 0 ? ret : 0", which is 0.
> 
> The caller then treats the load as successful and waits for the modem to
> start, which can't happen because the image was never authenticated, and
> fails only after the start timeout.
> 
> Return -ENOMEM so the failure is reported right away.
> 
> Fixes: 051fb70fd4ea ("remoteproc: qcom: Driver for the self-authenticating Hexagon v5")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
