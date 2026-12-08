Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706556;
	b=qFEVwWQR3ANZX1OxQCQNpYaUf9dhCHf9lwENLCw62IDIIVC9qrUDVCV371/CjwzrTdg5
	 YAH7WOBA9btI3dZr/7oNkv8mXx9435ZmY1kxnWvScrrNeeh5V2P128QN1v14YD2ImceJ1
	 mvfo5QWB5Kc0lR9gudj3vyWlDzgUDsURCd0DGnHurpLZFw351JdlbWP7F5SVc4bQbfyD2
	 nN3s0AOCk8hZZqmYk6G3ux7MsA1hjI8KJc6HhwCbv10hCo2p32GeMNSHgYWDN9c1emgCm
	 Zfq+WuhoFA55/N4npmuelcydVq2VyX5MZt+/h1wpXOZX01yRBfX3VwzBnl8o8jXMDlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
	b=ajudLQbMuTYtCgyFWPY1c+i5eLRuyrtl3E6dHNHDSJgwiQ0RgHDc5pNmOfx3QzT6bRTR
	 LxExdK9aqv8nFEh7PfpI6a3YX478yeILiarQOyNixQm/B1vh9iTWHNtV3Uamt279/cAQB
	 421Iid5cdcFB0CQ5xFZWZJKQcybt9Mi3VTNuSn185R/PDdBEGziiOtr5mmUCG5b0gmlZP
	 NgsTdX2cGdSBQS5OjNmkPDGpX4S19Wgg/7UTBEpAplnMM6SsrNn2747C+RvXeN8YQkxZ4
	 xOjMHmUYKikpeywNj98OqIOQ4/PQRrPdDkh/jtomt1THGGhpdG8607I+AVLF1vkiM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB79606A336
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 05:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB79606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDRaI1685027
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 05:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=; b=LCB6TLGTWPCmY9ST
	5TRKU5JI/x10/i8qQ8yFuICmmNYZ2whT34QImpbhjST5WEEB0hzLzb8kFLeiH0Vh
	pnD8YvhvyG+1rV7hwAjaAneXgkdsa6a3dahXy6gA/EIjwpkOerf06R3AE6NEkg+m
	k+pgLf1iJEF+uAy3QHnXK4XpBOWFaTFVfQ3SI/KwpkEW1d80BF+9V6ILHGMZhEkM
	FPLqcoDN60le6q/rAgAIXNhhXIOhnCNDBvetozgjbL1y8H1LK9f9ugSHDkRDbNaE
	8O4u/z9r9ahpgcoOizltFkfM8BQ4i6GWRvYgFZJbw5acA4B7VkCfc90A1KzNNrT8
	6uNNrg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt4dex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:09:14 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so5043248a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 21:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706553; x=1797311353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=Y7JJOYbbHy3VnmO+rNnvV853Kz8wzKsHDwWMcrZOvTsGujeO6G6rwF0h3ZTqlYl4pm
         BZFxNeMYDQFN+CkRiogxTPP72+uDJVJi68JAYaFqiL3UItrcjwk2aLSO84TamSisxQ64
         wVsfisi3pQ/WWvrf0GNT80glYt3RzG7Cw4mwoAYNuBtcApwiavuSrcowqmYIrsQjXVvx
         aaJuPbxgm9Vs5w5Nz5PJEHkyqt5MBypSwEdvpKxmuNr78O3ZuchXc+CRpjuLVyWggxSk
         6w5qn+wMzoO76b1GRR/XmeMNO9NVJ8wqFBuzYTUgdyDSOggKZzto46O98ZYt9msdNYPj
         X3gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706553; x=1797311353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=pdxf9C2xrPy4IOK6o+m9473ZiAuxSA7+4EsEOCOMf5vLLJhp/dvYJiX7QMnjKf6vbl
         c+CdqOMdLugxBlAg6kBaKeiUBOTCSkSRugPPiqYwRRpYaczNUPWjHY0GaqRI5nkxnUMP
         3YCil86fatrLvaL7GM+oeg9N1pCdxkMa7+p2aqeTmXpTRrz/S4c3lwQyHdaUBwT/1kPB
         5KhWLdFz7zHBbSptlTqpM+NvCeHCLv9OUPli9o64verUE33js0UA83ILs/ae94FFMDC5
         H9QRpPPnFC+a3hmZnUXd9Qu0NNxn4+t7OTU14N27gYdAO7BhRp7D7aKMEf+SuMgE+q+K
         yR/w==
X-Gm-Message-State: AB4q+uEuBhpGgCRB8LrFlMHy1UQQFK6u0w4j2t+G27qtMUxQyZK0zsnZ
	E5vHZ4y74L9ypIMrwF6VAHiDyeWwe12yB9FatXkRLHYbpmlXlyPM8lpPjdkP8ZNCNSrwQLUYvdX
	az5kOkqxEwz5e1kCvMooVceg2C8POAvAvmyUtZFY9Y5dofiZ9Lz+NixJF4FBX5Ixxcl4H
X-Gm-Gg: AZFdTZf/+p+ksn5ZSS1TPv/aIs8GqadexhhbmCIU+7UIYgpMwHWqckMfNe9pCkugPBM
	oI6Lqoq563/LYW632T2q2Dc33CL4bTrWK4t7pP99Pfr8+I+3MJienIlP0FDTl6LKaY4ti2cFN8D
	NslX0nB9YddXhrqoNZ4Q3CXizmm9AGulzTR1WfJVcVRcv4fvl18WfBvnJJoeeoIzhzPiHj8/Wt5
	1HaEfYxbBB49VU8UrYBEX4Q06BemgHYoMg2JZtJxe13/YfhtMcO9l9+SKxkf5kYzK2Xe2JauByl
	wUInE+RaOKJDkX5LPcu7HYN+OR48sF23bkSiUoB1YHG7PaYQVHuEBLogD9Fc6shf0yvBLmBji9X
	JZTZV8T1Clm4q8+d6wvVRfkoIjVceJL53YSs9f4cD4Np8mBpdGmcsozpU8Pg7Zs1e1p6N
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951124a91.10.1796706553351;
        Mon, 07 Dec 2026 21:09:13 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951089a91.10.1796706552870;
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Received: from [10.235.8.108] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd21117sm2213416a91.8.2026.12.07.21.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Message-ID: <32e51ae4-3c60-4be5-aa01-c8b69abd5b4d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:09:05 +0800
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
Subject: Re: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
 <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX7lNXuGqrKG1Y
 LekHzRAGHM/2+DyUGpYsYF5/6SILMJ9JRWq4Mgn9AHG+MNa8At/WRRhlqrigwLzs9SI50bxpexD
 nnPymS+YxpBOigyvZ8DH5WtghI2I63M=
X-Proofpoint-GUID: hkRmDrhov2uSYSMc9meVxmuWaZKS432P
X-Proofpoint-ORIG-GUID: hkRmDrhov2uSYSMc9meVxmuWaZKS432P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX4X8dKyXvJT73
 80nsxbs91d08/Alcpl2w6CXTCBiol+qQ9Bg1XS5N23IQagXsui55RRUAa22v7ZBTltHfrOSbbaP
 R3p1Euc0xQDhxdqK4bVp10GXsivbAmTW1CApazwc4g1mKGI3gv4SuvJBzNJTH+8U4RD5vnDeUFO
 oMN5V2sVBkrnuu7UhgCIelWA62ZL39rSrcDHpMqkrq4es07NWg0IEY30rmevkg1UQo5ncxNOo0Q
 eSsFM6uDnDZLHpaHRvTi+pTgRDgYoU/pdMif5MWeNwGvKU2Avo7XW+SQPIp39voXzACOyBKngHO
 dGgGFpW8xHNJXQEbUN+NMhcv+vuWSMaLQeZM+4WnGDXdb/Wq2tEduQNY7cQHnfFXndlmndoRMpR
 yLQlHdnU/D9Z08+dUnqXdbVm48YjiecssBQQ4KXItlYtE5N7tyTBPSl2czVx4ngrXAsEkxkuVbm
 XcOzSMYCeaQI2XahLsA==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b1790fa cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=J7oy1vuObNtVuxo7EB8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080020



On 12/8/2026 12:48 PM, Kathiravan Thirumoorthy wrote:
> Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
> These resets are required by the NSS block for proper operation.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-ipq5210.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
> index 76adfa8bf2ad..d15bcfff1759 100644
> --- a/drivers/clk/qcom/gcc-ipq5210.c
> +++ b/drivers/clk/qcom/gcc-ipq5210.c
> @@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
>  	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
>  	[GCC_USB_BCR] = { 0x2c000 },
>  	[GCC_QDSS_BCR] = { 0x2d000 },
> +	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
> +	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
> +	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
>  };
>  
>  static const struct of_device_id gcc_ipq5210_match_table[] = {
> 

Reviewed-by: Luo Jie <jie.luo@oss.qualcomm.com>
