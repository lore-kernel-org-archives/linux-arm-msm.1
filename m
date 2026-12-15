Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332655;
	b=XdZTIWwlr5kgWBTmmiWP3eoiTucH6WHuW/y5HdGA5AczKH+41onQ5mXqIVoRFm9Ou9XE
	 TxzFtnYupH1YJzmPsya7GcW69aARHwPcLUANcD0yXz/nCWDkQ6Sg86pNKT4tp/wM3ncSu
	 vTe9OeZ39IqSHYpuCvrUtAHV1Y10sFuST48sVEiwlG1mM4Rcb0gEaZXU03NLwlqVvZapz
	 PnOllTJqxkhImiIjFlNGOAV8yRBRZmXzoz9ZQMPnI2MGFmgNaE1dUBhhsTkse6w+7djXF
	 wnspeLBenlmi+MUXSJ8K9iv707VF5bRKOJKJYIxVADJWcLoXl3DQsPPUgmx/Tfk+IJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
	b=e2Z2aCJGtfpTP5CgIUsBkqcrEjQQTh/1wkG2czh5cdN1V3fsZvWBgcEDpWJiKBiC/p+i
	 f/c4c61O1Pe7DWCvAXkHsK28+GhNR8qyem2i4bMp6inWToQc1laEEo1d+2S7K8VDwCHdv
	 cHvOOLxlbmZ3vhRf8WCwMHSfRP0ksjEafHL7hRu6jQWygT3QrfnETesr6XqbNYvyKBJKl
	 2P8OE63mhzeZx/iDxDqmF4WXuaFof4WvzwEJvskKQNa+EzNr9huC0cse5gthvfM0C/14g
	 BmGp+2CArtLEfE1veSCtBXvB3UEOZR9GxKleeoFq0f9VkpBDgKFtfmSuOWOVFN9UsLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmk1a2wI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QC3Qd/tf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74892606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74892606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmk1a2wI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QC3Qd/tf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3uNZ1465427
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=; b=lmk1a2wIpgUzBO8T
	PD9N8uJbo7T0JYU4ZhwwGP3JpGQ9/hVfpPCKBnWgjjMWblbPOMBAh7L7mM8900Qd
	VL4sJmjt0CYRKznwrqxdWfPtyT3YNNYWdp63PrteysN5g5quccxwI254YvvPaD+h
	aZ5lPc5XwqeeoQt7D+eCHxQTuUtK5RloRR8w5rGwKUkBy5E0NbYzGNoYWDokSWop
	n2tH9SJ9sfhigg4Fc3MxIZmdwpz3BccmA6apmYz30LTU3lhyFFmClFeOszvCW+Rc
	ebWDu22BycFPiR7KgLgtP6KgQSo8fVYc1WFUqCX+FoGPFLccb4C8s98X5/qXxRi5
	RQkLrA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41he7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:04:13 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a12d30cb65so10414241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332651; x=1797937451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
        b=QC3Qd/tfFYjuF1s05HiIPtXoAeYtc9F2ClIvKh5EbmVNXHu+YRxAg5X6mb2I+/tws7
         n7UJnPFeXuVwhdM6gvz58iGv/tS+9nuONav/G8YxrwC4Sx2uQoO6QJcF90eKHdZoYmLF
         nud1pRi7wJBDIe0sjoSLAl/LPpEd17L9Dm3aNZuK933K8UdlN6NNl9C4rTS1DMA1zuFE
         dTDsWsVQ6sSIUqun9+/8Okvsx0a3H8CFa7SuqvXg/kZwuRImrl9Q26ggto1oew+b9fJe
         0QBhUPUskN+vcjTcUEXcK8V73/hYZ+DPkf7DXZJSQUDv/kr9ck+e4dinT4oGbrztEjxD
         SeQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332651; x=1797937451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
        b=J3RN9FCE3WH0mlri43w/fWW44Hr+EDH8SEanpvrMvNStmru3fx4ikQqx18pPzZviKo
         I8dyW1i5ZCtjToV0MJaIWAXLx+ArFGS8aWnaJH9St5tjtLpJXDVuONpS41zeEdFQjGWF
         2wMA8JNjJwr2ZpBS9smNkABPVq90i89iEuAONLGzm6M1gGxMKGBvtFlEaxXhRwq2sZ4v
         vL1P98IDaVZFA5sceVGmzuncxOTOugQ9qNNvbzxkmzvIBiDTKBbUN72Anycf2Fjb1N5h
         04Ajk4FEn7YAN0pNwmjtNAciaAezjyeRA6z9F5MIZ6kUFi7IWKEfMWD40hr958Ryyktr
         XlRQ==
X-Gm-Message-State: AB4q+uHC15QxV2LD9PdS+EaaZhOI/vyM+0m18ATbp5Xg2jCB0WsgJHmP
	dE30IbHJH0kDZHoz91hynTvzYJFhtq017oqqZcH6ZwvkbOexsey2g4/cBfrWAS2Y6GEAyFsS57q
	HR6NAPzfkeFROqoggkMqswHYtUdeJLXlxKSFHTfiMa9dTPxBRdtfGrAwgdcsT3vAc0oWM
X-Gm-Gg: AZFdTZdqbPyHoUtzwOQNSumKa43ApvNRpxIivkM9D1ZqdwPjRzRPoKkGT9Qa56Y3FhX
	nkUrc4xlMWzGCD4zWXjG1U8jYcQbst07VqtoDpHIFDPlglGy0QCnL7azXc85do+3S6Tc+Qylr9H
	w6sB9huYS+BCSCktC41mw1RFe+ETRTtENwV83ISDEpyGNvoOjk6zgQI0rvDO9aWRia5Tx1GgSfp
	btgSKgjcel6emysWcr5QYNryR+gzYl4cLKVMsqxu2IFd0FO2UfD0oem2GuJzneQZV9bE6j1fbZU
	Jo3XX2N8MTuVTJgraxu/Jkq8WM4/ajGAkYOubPifuAR9z4tZkNLvFsT35YVyElcfcsz4zZ2q6Qr
	0hhHOQFFyZy/TG9xBzzsrRAvYMcvagkj0WjCLPBWMFsBV2DAy4wpoBaJreTTUsFENMd8Ld44=
X-Received: by 2002:a05:6123:420c:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f1a16ca120mr407818e0c.1.1797332651442;
        Tue, 15 Dec 2026 03:04:11 -0800 (PST)
X-Received: by 2002:a05:6123:420c:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f1a16ca120mr407775e0c.1.1797332650837;
        Tue, 15 Dec 2026 03:04:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f908bsm46036766b.27.2026.12.15.03.04.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:04:09 -0800 (PST)
Message-ID: <70014353-5030-42a1-8bbf-413f6223d46a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:04:06 +0100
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
Subject: Re: [PATCH 2/3] phy: qcom: qmp-combo: Add Milos support
To: Xilin Wu <sophon@radxa.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>,
        dragon@radxa.com
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211ead cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=IXU4I9wpi6FiVqUT07UA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: 5xO_iSEJWbLp1nVT5RzC5o09PKInYfVe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXzZLchJMrozF4
 TUsoSSsCWdiPW353ifgMpchv6gEZQiLx15HWk7bUr4n9cGm9fxywXFfQnn6J+0HltNhFy2frL+m
 /jF+sfXpris8Yl3rzdIMcZxvAwElPFDyJl1DP7PnV3IRK95eKmEDtpmD0Rrs97CY7fhkdK69Dmg
 AnymHB/kZ93ybeohLXvnXHFxjwt1HUw3efKQSg1YfvZRGSOTq87RcnKi7SAxjN5jdoxSXPEfgBD
 ohnyVG8B0+5jmilfEGc8vEkyEObgC+a6fIqJjxMPeTdNDvR4rngssfqXqPv+6PNSvLck2bRs3O0
 dbt1eT8Ds9jN16gTzbO/0L/w9CjP0YcJPenoOkdCSXOr1T2nqJ7kYL87nL+0wY8VfkUd4j/+c76
 +anNf/3/KJJHIpayoDu5e6TDFDSgaB0HkxDc65upAW5gfOgRXOH8ZMRgs5ot4BBTjODsNRV6Gug
 HIWqPF7KCdh+D6lkzBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXx76tS8iKqqM2
 LPbdoetUuyYYZe4YGdNFWtDxQ1ju8RzCgtAtsX33c2kEstWYHROYzkj4qf+bJNG51kQc3oOrMwY
 FsIpKqbhK3wVbAN/n+rfIrpD0/0KpqU=
X-Proofpoint-GUID: 5xO_iSEJWbLp1nVT5RzC5o09PKInYfVe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

On 12/11/26 11:59 AM, Xilin Wu wrote:
> Qualcomm Milos has a 4nm QMP USB3/DP combo PHY with a 19.2 MHz reference
> clock, using the V6 register layout and resource offsets.
> 
> Its USB3 initialization sequence is a combination of existing tables:
> the SAR2130P SerDes, the SM8475 RX and the SM8550 TX, PCS and PCS_USB
> tables. This only differs from SM8475 in also programming
> POWER_STATE_CONFIG1 from the SM8550 PCS_USB table, so add a separate
> configuration for it.
> 
> The DisplayPort side uses the v6 v1 PLL tables together with the same
> voltage swing and pre-emphasis settings as SM8550.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
