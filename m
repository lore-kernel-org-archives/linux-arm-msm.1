Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588420;
	b=teBI4lTg3rS1xCX3nx+bMKiOLfOm6trLvzMEw4B5Hf98rFeV9dOb9H2BZnxV/Uhz+pOk
	 zNUYqliepaQoXbp+UI3h95n2k+F+GhWBvWGPxcfC9Fg4wK5ma9hNTiHnEDX+BTInYkRLa
	 1rtkKzVU6maeXZ80RBXwB5gNBPthdt8kIsGzjPjFNa97yXTQ4EVCdXEY9OKYPOmfjuls+
	 G4OUq6G60Ur+uvl2YJzSmFUsnbX9ouZzaJAoK7WPuavEgx9W0XB1eem1rfdbr/m/cgOzc
	 ZfRnN+BFXbz2EvKgfoDugz6eiGbUoztZbTuEbS2zk3VRVz1Ueab1OBd799XPUrXlkvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
	b=uOix7HIzVcviYnRy5C4KMYYTAvsQlbfyZHKxSBEDUQ38S7j4kCbqCiBeTpqJen/oAi0w
	 ghZrNXJVuhy+HlJoJUjJ4Np+pK5hRwWWhxIme6nFRk0N34pDj8EN4C+GXYW/PjOyj0fYK
	 E7m8FEig/p+7TixMat55YjW8MqDfJVizz1Fo2OWqj40k05mOk9kaw7W4gNzr3CVMPM5WV
	 XDxg40nkPrQsRRjc1Jft0SXYNSt75hI11tz6ezDHXYDXylwLEYEEaJeIDo3i1L9WFoiu2
	 IVkiGybu9tk9ABiTcbXWTG7yFFGiolDFOj2Iov9OOR9/6n0Wr9M9zOFAh4DBd38o7pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMlr31dX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4C2606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4C2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMlr31dX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCTU2015718
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=; b=RYUd1aKiJrQjgBsh
	7c9ppEklY8mIEvdD2bZn2OL2QibfosfnfO9gVFZpVvaMm+fLfKi/J4SPQ901zoNp
	deiQjBlQdRqUxXAh7WsfX82rMAemqU/CUsxIPve1MeZYhKl1IphPwXqYxNkxYnkx
	hrGCMgGZ8mvUZZDIKUxg70BAYfLHNhiZe5tOewARqikIBNSxn868wcS/xw/bBZoF
	/vfYWOOr2ZgOa7LSJ7V+LIXn/UUquaO4V91YeX17+OjdXQZEgAPd8id4FXCmb5Dn
	L5+N/8wjl13YtYmmAKQ+pNpNSl74l4svd8LLGN4u/U5NoA4By65zZ1vYmhEbsB4D
	WPnbDQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab41v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:06:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fd8fa45aeso22566485a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588418; x=1798193218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=FMlr31dXOlZLfkuIWqCOHVI9wQkMjMF6Kn8k8GoLLhzEraZ5qbIm3hg/DPAoYecn1F
         3ehGS0ZjgZQajgRz31LsPFvsqAKvQsp1N+M9s0X7K93BwbD9L1X/GiYDF03jAvRdsgtW
         sAwWK+8UlUmC/EphCoBTfPSUkq2HjZjvY2LqX5ZPXbRf5bHkfRZgzsuiMA4OvpWjLPEF
         0GeBL9MIrSuKo2zUbXUBchJhp59MRRctR91/ct4d1X7K48fBeLq6EwSSDUtjpnPR/cXd
         K0pOxgcCIo06RnEJc8PqEhFcQvJXg0auc9vwPurluvHdpI+w2Lf23gszJfIZceZ+822P
         UStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588418; x=1798193218;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=mCKOzPhxZAdT13NRmaDSAqDzO9FjmP+avoG22sz1xyo90sycsUlSGmFr3qG2f5Bqu0
         ShiGVCyzL+CQ0mVIKTEGscYGvaPioYph/QpSzcQ8N4UlB6t8B7yFVlwoOd+8nhNpEjS1
         CebgKWt9mCAbOllsfEsaqd21pAj5s6CZ2RES5IWzKWxjjr7hU9FP3AREsY9bEloEuP8g
         Cn3fmJfG9FpIsbxi59q06QkPvsd7y57649HgnhANqrg/bcv1IdDDxf3rfeMw7Kc/arG7
         yLVFtOztqqQ5fanFr1KcRnNkQLFh2+ZMC5bX0AsQOaYg2W2Aqj9iw/DPsqtmDLe4sNf6
         2hoA==
X-Forwarded-Encrypted: i=1; AL+hErG0/C8DDnXQfrYLZvASfWEvsnBevsGsQPlEVNGM46J4RUzDgcd6upTKWTET1BPdzyFGB9iDn8/k3qA74ESP@vger.kernel.org
X-Gm-Message-State: AB4q+uG6CihceH6GhJ4HkD23Nu3OkZ8h2DkMgiqguFMy/qveQ3e/Wfea
	a58WC6DXMjvBjiG3tggcfuwAwLteZcwYeMhEYdp/pWCXrHoMKXFjUGPb0y3H633pPF1Qgd7g7FD
	r2T16/7A0BP0a4lSL9sJFpghglxvy2AHBhPor7EM9IZvTP7CQhbOV5q5gPE6nJk9fqnhe
X-Gm-Gg: AZFdTZfsjcA7QAF5Ph0RJx4lT7EdluRWP9zd6n+gGFtq+fvmvR5t68mHMuS/d/TEsI0
	B565OIMr8mfPVvKv6cTPt09X8cP4Ask7VcdlpdzHR1Jwmoi/vn76brYsonm8rQAn+nTRqf+Z2hZ
	duj9KQF4ao7R0/14O6YEaHEkTXLat7VhuP0J9jptEqczMC116IkAFn2Oodfo5Yp2qVvXnGFWESO
	luVjCvwhkD66dNe0+I94FxtNKuYeByUQ4USA21yfNRTZ5KtwNE+UJgsrwWoN2uZbfbGTpHPnBmn
	sbXXwJvbQo4/LaxMVhKhVuuU7ZCD9XtVcqkTnkSka8kwW0UioQsXMkcNKnVr4xr77C1GCeud+oL
	Rawcfv5Tr3PBLLsYrOhINkjHmlMBspGAy79M5M0opQTNchR5KVtitJsGm4MOGRmZ7dV1BlvJIdG
	sgPI9CQw==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758049685a.3.1797588417909;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758045085a.3.1797588417401;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3880194a12.29.2026.12.18.02.06.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:56 -0800 (PST)
Message-ID: <f9d32bf5-e349-47e6-bb6c-8c3149d67de6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:52 +0100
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
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2505c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX0gg8hZFqYCih
 8oI+6NGKEjMVsCzQ7xA7e2wyx9QqMO3MkWh+fFcD8GvQLYY98gt663R3np9THPudTGicr2BE6oP
 kIUG2mD60vcparXrewqWMhblaQQ6i90=
X-Proofpoint-GUID: o4uu1h1Snyc1SEdoaNpZfK_VC3xuBgkz
X-Proofpoint-ORIG-GUID: o4uu1h1Snyc1SEdoaNpZfK_VC3xuBgkz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5Fd51ZyaLGJ8
 OHHRyTbAspbOlOin6SmNMwRMrdC4wQRU8ndI4x2L3X351xf2cEKBt6BhhJHvA4j7ZtDNwQ6P4/c
 OmGSbWi5Uez6GKBsm6738NRXMFmmmgsxcyP4VDSoU4wwKs3W+IpyTmj2Uqs+Il24jUrK3Q7pOIT
 lgPvufcB3EB2OOMEP8nanSu5MUo41BLDXcuFJQ3aQ3bCP31bCdETYLJutj2Hfbo36kgyMxyvODy
 5PfXrkytu3qVbypNu9joEXd2XuuTea70sG63/+s3AYuFmydI/0Gct56AUKpDCCRyPkhw+IPIVbw
 hmP2GILICZNhFekSO3sOolMGe5J85h/A3Igurb4MxB9F+xkS2KsS0F2Qy5yoPMJcIcojvT1cGf/
 JQ2KL9g5EPNbGNJ6Ifx8H7jm7rsuVN+T6t15ewJTkqLpBYkl2HynOyXqJqQtY0T+HA2jrBnHbHM
 XSUm1pXTPt8tmk70otg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
