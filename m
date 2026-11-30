Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032200;
	b=ZPlGCu8XYj4ZeIw7seEX8Wvz5uFXSfa+rO/XMfP3hXeq3wLs9tB5Aa1zKvF6VsfBimZR
	 VHdpZgSZSAgPYumXtR6x5v6xYXHOVexX4M7CnOUxGptOiQzvZOPXxih+wHSK3PaKMgeef
	 qC3n7Zu7B7hv+Sx5277g4LIk3tc/3++5FTAVf2efApfVa1qCXent0LwPSoLJ7vizVNNxg
	 uc3PATpbTGgKC5NntHUAE/hqV0R3eOPaQQkHEdFhSTwSSiI785VCY9ZypSTvA9SA+tw8F
	 a/gxLP1xNyr0SC7437aGQeeJBqfHnyRZYoG2RQNINjyMZv0Jek0s5mqnBonGnJe6ueA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
	b=vECzEliIi5mmkJvzblDkOD7iAIO2Hv2tmbXzW2S+KBFoVgmirrMDdgLpQW3UvfyZk7Ly
	 wVCwJi+Ww5REecTO3L28tAGmdqwnYylbLhjx9w65MG1QKO6DYreIxy7h6D8Dq8Q2WQqX8
	 /jqx/msP7f5wLYmnc7P3zIBS2W6iTEvreITxrnNloXPR/rH9iDI3W8gDw+mN5PZksgazE
	 9cxqb5lylL5sO9TXofBRPz2ev/rMjFwDBwOZr9FULwtmgnmoKGv/U5ycWT/aO11EIzg7c
	 rgu0NXAGhmVB+du0vqxAMI+XCiGjq9zye6m3+whpdbL/H6yX9WbI8P+WYxLoujENF3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkqjWYg+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E78606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E78606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OIEt0g9m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkqjWYg+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VDri367386
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=; b=OIEt0g9mXnn2dJE4
	k3omR7l0urXU9VVwrFx/0zTPCGkunyrPXduDtHO+zSWd/NrXJQGDfAVL/pALjMXI
	3xiKlr9Lhgb5gI06M3iKOWQ4Znwl5Z7T4307Ci1+neAhhDBPuVTVhDcMB0mfop61
	kcUKm/6DZonXbAHGA2Gvjz3ADmLf5/5khjTtjbpJEAkUJROvUnsvvb57ESS7hnIX
	In7ykv3pe/QZINZiySBDugaBfCW8CQ0V8H1BuzHnU4htLy0kvYhCoQmM71QaaZP1
	ejrmKt3C9x5VQjHWlIeXaT4g59HxGhL3rzC/cJ+7OPlUecAJJLMk76bYgFQd7p3j
	3Emo9w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sfs4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:59 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso10891321cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032198; x=1796636998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=AkqjWYg+pt6J9bAg3o4YYKOIDqs9oDmLmLWbWI20J33ZLEe2FyFXrXBaq0sh0rWvwL
         5wK5V2LvRf9de+sc6fZOrvGZpkLhJZeolwuPkHnTPqTXh8F2Y/nSqriu5S0OtwehDLKL
         N72ZdYjd/bxhZGzjxSlO1uAGjJLwCxxTnFIP/+e3IA9wJg/yrI3FdbNHuvbOIhDjjWD3
         dnhMwGqweqwKdqq3FTjAokQqLgvNU9FwNvJlO26AYlp374CoDfIm/3TzrH9BsARtGS8h
         uiCSVEvMQVbXjyRSl4m45hDH0LmwNUHfqlEEGjvhVN5cn1yQV+2+3A6HN7uzM/SDqW8U
         Tvwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032198; x=1796636998;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tv2NELxYLxzlj37mPQkfyGSpimdlZ4Os97rrMVXlu0I=;
        b=zHTlERPih1wGqFtVW2EUk/KBx/ym2CBu3MtcmUSBF+kHyMWlNyRKm46mTIVZmVXqGt
         rLtR+e038qMglARi3+lbNDl2VXEBQuoxjbxc0yv3xLHBkwrAtHiym/aGIx9vHPKK0SF8
         utU8XgYNxVQE1B8hkj+wsX8t1fm3oHkyUnrzIdGTojP5TdtgMMWLpq3eWd9UYyBl2Uvg
         n8adTIcfU/G5YAHcCnyHOazvFD2Ae3TZcddRufrB7MWsSozpWNMq5SAB1htdAsJMhbTW
         yTtWKT9x3l3GXx8smeLkpdnVs7Uc5j6sCCEQ1v5DE1nxxi5bVAsYzZ7ShEOvVV83gdm0
         GQIg==
X-Forwarded-Encrypted: i=1; AL+hErEXFCI7umLATBmIIq6IUbdu/yQ/WIp0ofxD2dwtwSwbrOHnCtLLZYLi9qVvR96HQ92Gs00cHeD2gJcCFHyJ@vger.kernel.org
X-Gm-Message-State: APuU4Z9wn1SO48X3Pz/Fpe1p4dKJE1hfECnWfnF2ba1Fc2a3wCfnekwy
	bqR5p1efwnW20Wo4k3cCs91ot+6uFk6+K5a9OEOmymw4DOoSe3CKqz0TvcXc7ZAFu2625MkyqRA
	7dK/Ik2A5jDN06KXY1X9WElf11QkMIUyJ10BlC2vNC7smDJkpmN69hQwfI2l8L4Ja0/xb
X-Gm-Gg: AZFdTZdq0gZQVx0F1ID/PTRR6fTY94ulQpjJPMcXRUn0eno+rjkT8mvnlOdiKYvxOfB
	7gP6/4h5U0BJo8psYVE+Y06ggzHKLqa5etGy/P+72ZZngp2jRErwCeTpikh+9PNgqJABR9dXK6X
	Td9m9ppPfwy3okARhxc5GaH3x+lEXLNpvwfGmCoUeHLJEehn3JmzzT2b6WlEtRKp58MLUbif0AJ
	pgmMuzJA6py12BrU1wFtS0azYXCYDsn5fjvQCJDiZVi8PTU9AEIRLhispGHWwsYsJXbI9MppopR
	PXUlhZ52P2Hd7tc3c+8hINMRRGOADqj1lk6lP4cEn7CU5IPBiY9XkwPCcihCrTj0wrtmmH3i05Q
	csZ+2uN0/2Jw9qxGQve0RiePyKypQsJuguOruC0i123Yt7iNm60ObXeZUntCZF4gY75fnbmw=
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550731cf.3.1796032198576;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
X-Received: by 2002:a05:622a:e411:10b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55d769e8959mr553550401cf.3.1796032198125;
        Mon, 30 Nov 2026 01:49:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm159169766b.32.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:57 -0800 (PST)
Message-ID: <34b51907-f875-4445-ae33-ca4e1d4c8a46@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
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
Subject: Re: [PATCH RESEND v4 10/20] arm64: dts: qcom: sc8180x: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-10-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d46c7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=DZhV75aefbaiF617SlkA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 4mynQFrA_wfyK6PUu9C5vm5CPafyaBBA
X-Proofpoint-GUID: 4mynQFrA_wfyK6PUu9C5vm5CPafyaBBA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX4NCduH+wZTTY
 H/lx3fatddietmNZ+4tQrCgcIpRvAJUNszRmggd/YafkdhFqqFwWNWQrlL1evPZ/pPJoHS40s2U
 gf/mLZ4eH6oVLIZr7MQBiI//uAFUzLO2uz4oqf4arOmhEOhCUHN+9Ncj+FXH1C9nq3TNZQTtVIA
 j6i4UDwfHJ89V25WdOY9cjjmWXeEFtRGBS59PPh6JtN8HegxQTLjOAD24PDEF1soKQXjY0F+LpE
 s5+m3bLCpEXdPx1W9VL2baFbKdku6ZAWgK738wFCtmcUEwoPnHCt0qrlQRyDvL7luZqXfZSn73W
 2XDH1dBwi1McuyGPlGzZQObzqR3eLDSF77an1oI7T84HB5fjTCdV1VTsEBQmTpYt/AMfuBkuhYp
 Vp18M+IXzFdZt649h1RRNPPvZbF4+S1CY3Y6VbF4/nOEVwE6/eco330urgmbHH2eJUgLB85vaxn
 dfNGwLGxpfO4Wm0Qp1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwJdkd/+cgfdq
 yjKT04+ZDAlizO+7cyAe3YKsRUZmi5lHHOuOrlaNUo+h9EnqDrw2ZaivLc46XhPuYZBOMHTEXqN
 LU7eLUxRSzo3tyyhy6zI7qCNhsSBU60=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
