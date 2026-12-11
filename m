Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990506;
	b=zdzw/IcQ2vsw12BOiJ9T3onk+mF3D1oCUqQBeTWehigFZCRGcH8r2hMHQ53y7IThoMhF
	 sbS+Pu6Qh0d+uV4PXwjPHcr2ghr/jiIMdwSd65L7zMXIQtkeeLNuNR/BqF9C/wcOpGBQC
	 2jo1MXTQrcSx3qmhgC09h/CIGt22qTdlKiDAnpKWbDizXvEaZjgHyj3ioyab9ReWUSilT
	 JmsRJGBb3Y+UGOVOPAUVdVcpcHLMhGoC4nCwHYggxitUgVrZlNJzfuTzeFFy4J7HbudPP
	 6HEJmMYOCVAoC7EMo277t4MI75zhQSCMGzvlTZA6Vgx9Zxc7ej6hdDy80R+ciOUSXMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=;
	b=kvIHaVeEjiydS8elFWekyjeIcAU3bIxlTbY3c2ZYpldlypBI6e/gLRJjal6lmNt9ULyQ
	 AsVcdd7L6h8fBghxYdfYMIUG6FwB75y08AOsQn72olCEOEzQXC4SpCbAGmzDg5HEp1rI0
	 V9X5nQpKoecS+jvoTS3U3j1La6jr40jXmWoNcBZinBJWy7s7LAcllORfDB63N+cjYggw7
	 TV+hUI5XD3Nv9ZaLbetGSHwBsliyE1uKHw+9TnsEQsRDOm34+fjZZoP10PoHRW6pCShMn
	 jXaE3K6PkfKPipcSnb6LybRR73w8qsu3DJNg48fphirENk4bbkw+Erf0EHl61Jgp6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvMHLj0g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X78XPPcC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19002606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19002606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvMHLj0g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X78XPPcC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4sj130741
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:01:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=; b=SvMHLj0gq1gMwOup
	J38tsliYLDcqTOxIlXpIBz7t6SCpcpHixDrBjnlut8dga2kokI2xBsNK+7WixV22
	sm4ru28VTjLHnTIVLkDnpXu8MeQasGzxaSh46fRjLIsMP/mrn/BeChBICvSsy82Y
	jOIXLtHgGRvEowy36W5qJaBPSwq758BLPz1dGRk8VAWEvQ6gtRk++d8nVQCGRX/5
	PaDIt4sEsLWaJRRYjV8DsvMQl2QS2vT4ZquhaRF4fB7EEx2H+TgYKJQcSnlvySTR
	jX/GlOe6DeXJ3A8hFi6G6tGlHHVYoPDnLmpG8VIS4Asf/Pa3KK8Cs+14LmWu9go5
	aLSHYQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h5r8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:01:45 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so8716355ad.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990505; x=1797595305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=;
        b=X78XPPcCiQXsiIaeUh2WazATmZu/tAj1LyqW01rGvxzb7GxwXPq1a4CMn1BLmV+WlX
         StDYc1dhfQR7ZEy6/LIvouN8uSoFjdTo9xq5EY7bjE7xP7Or4mCraXEihznI8aNkfCdC
         YiNJ4PAwYE07UFjF1T06+BMcdQh+i0NcN5F/L+qCHjQ79T/dZyC+atiDvSn8+fHJeaIm
         O6dJAOR6nov9mk/CbzgY7oaHpZ2f4rx8+qE9kQW3/c14Ip4ZI8ednoBhlO+cgquI6XDz
         6fSdkOcYPngy+c7CkzfIyKoqhlEnbDqmeO9hIfUz5lv5RxrA1I4vODpUh2q2yObslteS
         7swQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990505; x=1797595305;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1L3vE5xchL6HyhgSumBddpcaJ8SEffGa3pWasJQAcc=;
        b=uIOY0ah+njCSebPlbfsdwEOnoNQUPeClMmhUErTTt8pNH0E0agFZi6f8VWsyDR9IL/
         wYxqrBEETeDP6hcYnvOCyiDYOCjL277OU5FFPjBrhzFLxZ9Z/Kz69qL3DZ25+Te1C+Qq
         TLWFshj7E45YyXXbifMdTWery163UYc6Gl/E5oiTHPoI14F5hlNdQ2Alu+XQqdCStddj
         ytjuHJDOPlxPpxK4xwQy50koV3LGxSAFHWN3ZtWbozr57MRKxrzamC9fu6BzZ793buoP
         L+dmUoA6m0BGRrbDVIOExS9LSxrB7kOipeBcoXmMVwrKGvTl6R8wkQtJhMii1o7JRFw2
         oafQ==
X-Gm-Message-State: AB4q+uHutn+kdG31XJB/7RK66Tvfw37ZedhQbSfkHKaqu7bYF6dVCtiN
	7k5n6jtMNtNAetgfnZqPmkwV7g1r3otDmi5Fcffj4pzEP33OGQ5rbW6VHyPUws0nlCtmXXou++9
	01CL3xxVINFPwlf9UODW70DD1oxFWkSvjVNs/8o1+7KEY1GIhAYylKhWEtUKC6yq7gPv0
X-Gm-Gg: AZFdTZchSJ7BwajbGOhy3rUuWPxv/ulx7k3yKo9/rB36ofiIvQbeiFo7TzoDJNPLDvX
	uYvae07uXKj5Tmr5ZQtVzqkx0eKHs9rPbBmxESKCEY8jlCsCf3xL/BMTWduVRXyW+s0uN06PVpA
	M5+4L5S00rqS2PP9VLzJPrnLhFU4A5/6JTtOApHRf29OvFwtzZZATFoUx0+erZ9TASx94wKrdlK
	FRvkYqHuPy5Dgy1I8tG7G7TcIT94Mpe1YenXjRHM0HfuzI96n5fDLz0prR/cVMRxItvlD2T4wIc
	+e7H4ZxxRLQHJYtnrM4AGPdQzcaZm30I5Ch5mXK7Wv7BRqhnaOhOg/DGzCVwtxMHx807sjTo1BM
	TCiFLooo+e0Q+hI/8gYkx34OOslsNHzonvpTNhbRyIY/nmj3lG9Qm7C8slvIfY1KyabpH9qK166
	GsDQ==
X-Received: by 2002:a17:902:7582:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f486b781a6mr6571895ad.7.1796990504465;
        Fri, 11 Dec 2026 04:01:44 -0800 (PST)
X-Received: by 2002:a17:902:7582:b0:2f0:d98e:b8cd with SMTP id d9443c01a7336-2f486b781a6mr6571735ad.7.1796990503928;
        Fri, 11 Dec 2026 04:01:43 -0800 (PST)
Received: from [10.217.216.70] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d0511sm16822655ad.5.2026.12.11.04.01.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:01:43 -0800 (PST)
Message-ID: <fde27af7-c5eb-4c66-8336-db5cfc360ca1@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:31:28 +0530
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
Subject: Re: [PATCH] clk: qcom: gcc-sm8750: Ignore PMU gating of PCIe0 master
 AXI clock
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Melody Olvera <quic_molvera@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Language: en-US
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
In-Reply-To: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXzAvHr/sbN4bE
 E7/NGHANbrBRi3G5nVxfHY5MthaMoXR9+ktyIQLTODxMzwO9Xxzo+PdyNDYPgcACdREkyRw6BXZ
 q5eMxFKKNnD/wpFjavNN7GZZCxW7vv3kvef/blprxnFdh5mFuTA7EkWZELRC/8MLBEKDzvcRHjh
 aDMOKrjBecYiPDcke8mAOAc39r+vWGwIlwiBIlvT8qvXtRyFKQahG29UeGcBIFA6VGcqJ3ON/f+
 JAnSXl9ukNBU3QlYHIwL3yV8656JXdYUX9JG/ft2FsEVRIRHRAcFnDGuprbwRx9GY9nYXfU66dx
 oy/aZarSx1PA2JPkGvBuSSGErheHTHM9PtrKhAcUai+Ql+PToE2tc3NPav78MIYQWiGWKYND8F6
 5drnKlLEnlLhSm0Lj7UOc1je2l7fehvX9elTtXKwMb0Av9nxOgnhT/tDKU5F4DuFbGM/dfj2GsK
 1Jcpieg34iGwt7diw/g==
X-Proofpoint-ORIG-GUID: l1uhh9ISSWEIUwu8Ib8aKxeUOWpqlZuw
X-Proofpoint-GUID: l1uhh9ISSWEIUwu8Ib8aKxeUOWpqlZuw
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1be629 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=sJz4SpAV8H3t2npvi_MA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX13G+4CLYKNWV
 AAeMRHPKrR0RFfOZV4MIBXjNoHGQj3DTSkk9g6DkVTMEYFRxkApykcVRF9Z6gzWLV9UkLjfiUnR
 ATN4kw4NUNyPfXhINMslNQIkbAQCxEQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047



On 08-12-2026 05:03 pm, Krishna Chaitanya Chundru wrote:
> The PMU can gate GCC_PCIE_0_MSTR_AXI_CLK on its own when the PCIe0 link
> enters L1ss.
> 
> Reading the link transition counters of the PCIe controller through
> debugfs while the clock is gated crashes the system, as the controller
> registers are accessed without the clock running.
> 
> Set IGNORE_PMU_CLK_DIS in the CBCR so the PMU does not gate the clock.

Ideally, the IGNORE_PMU_CLK_DIS bit should not be required to be
modified.

Could you please provide more details on the specific issue scenario?

> This keeps the clock running while the link is in L1ss.
> 
> Fixes: 3267c774f3ff ("clk: qcom: Add support for GCC on SM8750")
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>   drivers/clk/qcom/gcc-sm8750.c | 2 ++
>   1 file changed, 2 insertions(+)
> 

Thanks,
Imran
