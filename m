Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337138;
	b=WVmha1vKn+nun/humpfAfkm6khXWDqCx2wxebmjeceMmcqMLehDZfvVPuWrw0diwvgIT
	 Giv0DxbzLKvpcVzziLGMTXFcL1uR49uqwb5/QCvcTEIDcYRZEaCoFT97ilpRtPgaEJxLy
	 ZOzJsCnvnoChRpC9AUtngRMuOHvXLz9BpD6Rw98f20ri7PP+5oUdG3EuiJmWHQux1G8uK
	 VPbXSK5lzORyGG9TR6rZA26N4+8S6s7hYT3kiqlBVHYjC2COcoDrMF3R/UfpDx4dCz1jB
	 nLGRWiqDia06OoP7BbwOnzfwOR281B85WmbAyIXJh5JlXFuSDXi8No+XVVxuBVEzhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
	b=ZLnE4SMpRgP11qfPTCQCQbw3JfpWj7OtqrVKp3M+GbPA6OJhNYSm/aosEUbyHuaRb4gJ
	 YMvo7OGbE3lf7bDIVkjqZzGvkGBVJ9QhwhjM5lypIfFFPPYAG8JNn5ILadg6QkYa24PhV
	 fL0viuDLlSBbfWZBI5Z08rH3AErcSJ5lq4qbdoOiyvyCIwpeDujAL2By1Zegd3zmhx4Gb
	 kzvaV5q4VSg3BaL6GqJhdMdQ0wZYszbTnFC608X/eK9QVtFmIrdruQpy1VoNXyqZm2FRs
	 jdc0EqM+DWYDtZYRPzjniITZweqTSGX4NO64bbjozmGOhoboNAVtweqwaPJaAwcablQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWTlnE3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TI9v2ReY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B53F606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B53F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWTlnE3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TI9v2ReY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7clUt3917494
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=; b=AWTlnE3vOKO1h8+4
	L8G/AZVu32KH1zgLIAHNLZGq8cXeop1umM4U1VoL1lxwUyTjZZtyr2BSNy0j1BSO
	EVMjkImqdXH8pF/5oyZg0C2L2JIUUqh8HKe91HqvIesRJk5xRM/HIBhrz3JC68Q/
	wWO29V9XrVz3xYiG2p680JYzd2xLX4zkewOKt1Xk6wKmrH5evmOlahc19LOzwFIN
	xrat9wjKCT+K9RaT+heUgjKtiF0AEzPAmcxxv7cBXTwPHvuzmOrOk+pAge1SsPkF
	Rs21z4KaZjusk9jgVRYyrIcVK6m0ubfmEan4PMklu1BWBMRUXIWBr1OhynWk48JL
	AtzHwQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsanu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:18:56 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so539541a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337135; x=1797941935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
        b=TI9v2ReYbpYKE6UDi2kBMbUHP8iUFyaAwUzdSqqiKtDA+0miN1KTp+aHB3BpBNRfwN
         2KsfqnYpifGkxALUvYd3enx1d7H49hZXlBLVqxSuQpmVcyX66yQ73AXQ/1oWxZx9oBOJ
         9WPOl5lCsDHNwTyR2q0e30+JLqy4Mm/PP/RcQnvorbFLshd9/eB6ZAY6q7A2DmN84PPb
         hBxRdm9yBtZo/MVEzBvoXp+x05a+X9QpVFpyoJmY2fXdv6G6L0OtyIAUOmG83PAywR19
         LROnb5iEg7+cKHDORRLwyRzBCBBvdIbBqB2Z8p2mMQUchdJ0ay58QyAOO03F5xFYyG6o
         dG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337135; x=1797941935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
        b=m02SBOhR1IA0QIc17Iu1DIW2Ac2OTiDhE+dT2hy4IY4JBMDbddzufb7Y4nc6u2KvHM
         bmtrDfpnqFBtT51ajsTeaOv9/+eQbtZYE5x+3P3Ue2PqkgTdIF2cZqcqIxYz86gF4wFE
         ERoXzCobpDyrRH0q7ahKLXyEsm60N23S3beRZpGWcJU52irGgo9ocIVpxQCcMtNQ6uRx
         1BdmjjEgJiaYMgArHc2Pj4sk/jp09RzYavuFBzJ6ZfH5elHK0TY0R4opS4ZTqDE5RvuW
         kF2T3TtK3EmZFhfejTGwhhmyfjckPSXKwOzWr49vETC63ZeH7iBSaEd2OIPCf4vzl4EG
         eYiA==
X-Gm-Message-State: AB4q+uE7kwQMI6BgfPt97xuBfKNisOj+B/HphZSJ6owA0g+4iCEZyB0X
	9XQ3LZlw+Zo9rCNhqCVGhtKQ7Q0FSYO6ItDUsm1IDK0j7C/YcKT5AHat4K189w3+Exxcq1X9ok+
	jFwEFbGVaiy+M9h/oLAsBNSTY9UrFx8tCtlSb+un6Bq6nb7IW/v6uY/UKW+aAetHzzcKO
X-Gm-Gg: AZFdTZcnvOQuh4aSubI0z/7mVZs7wgPZYCMoYRZGb9cEWbHU0eoBtSnbRAx9+sYtxAJ
	b5XOu0B+teBj9tmVI9NldI15r8XHRJzrbVChqL6MGlxDQsVMJIAJi++/2WpsbyYZYmYUNr5eHsM
	eXjQy5WMl5nMyfnGKkLYdPNeTx9/FLRM4yFIqcFsLglkhvFZpYGT/AsViCipnSaPEHgrc4kAkZI
	4SIFT7Gqdj0M9HI4jLQahfsmJRZxzqq4evaK49yvn8eAydsmI4zfQ6hfYsA5dZVCF0kpAYwpDoE
	B+0sIHip6NAUXlNvGajWF8oFwQy+Ifbz9hKD6PstzCXbW1+wYETXzg81OsEZBjA8vJj4pHwJaJw
	ub+qA5fJCnxdv9FkDc7HzV6RsCUXR28s7xWKPaIDSu4hVLXnZvO1nGHJXm7orAL5N7GRxErZv++
	dhgNo+6eiltB163fUgsvcl5A1R99BIGpONcYg+nvvyTDMEKWejiDTTaMMvQVTwZxeNqQ==
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr7896283a91.60.1797337135400;
        Tue, 15 Dec 2026 04:18:55 -0800 (PST)
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr7896254a91.60.1797337134891;
        Tue, 15 Dec 2026 04:18:54 -0800 (PST)
Received: from [10.79.117.95] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm4013036a91.13.2026.12.15.04.18.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:18:54 -0800 (PST)
Message-ID: <af21b2a5-dca4-4ddb-97be-233a324084f6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:48:49 +0530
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
Subject: Re: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
 <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: cj4wknhBausYFmF-3aGV6Eukzdj1RH0H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXynYL15LhTKVw
 Tbi55IBA1MT83+4ApR9TVw6ar5cMxwl88A4vcUOvQutjRsOXuVhfj5KfqbMW1qq5/EX7KYxGblw
 LTjOTjO9EoZuetAknXJyQ04b49DL7ZQ=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b213030 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=IgCXStm6BVK3_8f6X38A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX6jMNEBIP/8s5
 r6hwIVzrzAVLA8nnSkxRtMfEAHy6EPcHti2l1gq3/YZ7oOqIG7Y7S2v2gkbUcvdZh8MHSNmtCcg
 F/dgLHWcQyWrMM9CZ8QWWtxj1106TQhjD+N5iWJtWAvavDXgAHyEbUlKb7JpAqu7oRVSe0dre+w
 PVu1Q21zBi25A78NtGRnXxuaFqYjaVPzTIywOblSEwpd3e4zNvloruwO6w1H3J2vqFWH4tF8/D5
 gFHTlx91sq8nKcgAjti1SBlTr0uQ3JkpOMyTBuYUsuF7jp3K6KJG8Z/fl+K3kgsS6Q4YQg61+3Z
 KEfj94kyWpwdg6MejBObMxlddFJ7Sj50Ob9rSCQ2p/6Qg5mwGaenZNRV4YPiVOCSxnEa6hJ1m96
 C8doVsLoNztm5H0oxEvzAxNWfabMyi4e++Ox/Y/G3UhybrABEhSmgsJlaQqqUeAYoj277mJyxX0
 vh5/16G2564P3fPgSWA==
X-Proofpoint-ORIG-GUID: cj4wknhBausYFmF-3aGV6Eukzdj1RH0H
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

On 12/15/2026 2:17 PM, Bartosz Golaszewski wrote:
> The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
> the same as qcom,nord-tcsrcc on Nord. Update the driver to match.
> 
> Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/tcsrcc-seca.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
> index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
> --- a/drivers/clk/qcom/tcsrcc-seca.c
> +++ b/drivers/clk/qcom/tcsrcc-seca.c
> @@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
>  };
>  
>  static const struct of_device_id tcsr_cc_seca_match_table[] = {
> -	{ .compatible = "qcom,seca-tcsr" },
> +	{ .compatible = "qcom,seca-tcsrcc" },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);
> 

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
