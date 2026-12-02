Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202620;
	b=quyWIIr551wnVqBatc1k6E70eSkOZ3I+1SUMbKwLL7D8cHjjSKe2J5WZMbVVlMw/Xg5W
	 DZxPXfcjTSnB06GAFzB9fjPWbubMPx6bZz++/4oadjUV5jrAJsJY6XT+Ak4PHdxxSUkbJ
	 NZGUgqDrFKbzkrnPDcYTrz5E7gtbeb1TsOc8CPvHVaSjqkBudohDJhMbqk0Se+9HKbj2N
	 saCfD9S4OoOL7wpJCSqcRUAKumNpD7b7V/uMf7k7IIZtzdBBZw80EQHMoRIE3t7kz8+nU
	 XewFyle4HTkzpOqKtTpgvfM+xh3JFgCRUobip8Ea97es93v1HMs5SFlYdJuAdnlNNTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=;
	b=J2WO9+laHRcjlmn9Xu1M9yT8Bjh4CYQVkTLGsN8mPo8Xf8lhMRli0o99OonpE2+mYzrT
	 nz+OLDw9+OgnfGhclf1K2q2ziiOyCIcYE2PfhIXl5kEA+JdL5EmRgTqv2qD4lvGlF+J2N
	 1iBfPR1fXzcmZgph3dvtphkyo6yHOVyCx/rIjQlX28SxPtnzaUacP490Y7JshUzByfwKD
	 UvzzGQ3+jCqhS+IxMkBH5oqbYQgjmmids0sPKCK6sH9h+eFIMJ8sWY4vyQ0i7gLHnSrvn
	 TcdcxuZRoXZMYRA7Klcvuhfz45jyM4ynTrYnmx07Yg7vHtw62R39gEqddw7EAwclVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXo4GjPr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="b/5+uD5b";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D07E606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D07E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXo4GjPr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b/5+uD5b
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6492382949
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:10:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=; b=UXo4GjPrOjtk7Z0h
	upswrJNjY+pPhffek0RzRHBpPrg/gs50pdX3DN5SoyNdvx2cicHo9+p/dsAFgHs/
	VcOVcF11J28ybZRucpkMqZ3J8W9e2Ta2G+hzCHUb5zMt0H0L9Ki7SDmgmGDhxgDs
	Rczh00N3hCXVj45T1TCPpyMZi70YdPaUgAoOB85U/EjMs2XEPS/dZRj3jJsQm0is
	PBnS37uIgeyIe/PTf2o5DkNA4lIK6+BRZCFKmhJ1/idtMta8QNrrXqks2oAvxJPd
	UJSGEgTjf9MMbnCZViteatedcMHraPjuvc6jzXKc19Hg7Cda0LfD0CPWC4ASKnnz
	nDC+BQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jgp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:10:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so18714191cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202618; x=1796807418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=;
        b=b/5+uD5bD2wjopt85gjW+uIx+QWN51x8FvrwhPQYhlEZ6PqSSX0/xDG8a9qp5hjTgs
         R38UtnF2hUZajdmtDcTN0vaGS7B+L8kDwz7A6wykSriumwgBCYDPrUWFNbXnfl1lCjnM
         fkzub91tshAxUCAUL/ucCPaPAclj1nXzC+emNX5rFHoep0lsxtJfM/F0dEdcxnx134fF
         1dCFnPCGUZ1Uk/TcvxPSsOd8Zj/NOXrplrwKFOABPp9RT6xzTfmdRwG3nWLC+Du1F/xT
         Mg8ndWDySXi3DARdluMr32odfBPwDTmw2Wc3kWbaw8Ty5olzySNK5MP382ojqjBP5HQG
         MWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202618; x=1796807418;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIbZTtOIc+zS5wwgB0Z5oOREy/O/hZNgGZjcd4Id6TI=;
        b=dGog7Fxv/CwGXsYa1sVmQ898tWLhkW0S16VIfSs7UIupmDPfdOLNE/fYW6rvQVHqAj
         qOgxbPvTntUxrDNuMZyaXWvzqRlflWF+Q/vnUIuB3mcDWRbZxRu+n+V3es/V9qJSdhZ/
         gL2GR4/MC1Wpmd7MBUhrayNLjJFI8jYcis6DvNQYfFRya1w9Vvd9KvWcdHBkzpJxrG/z
         xxpZTDNOtkzxRyvI0boQ+o57yTpmT/tUmdDIhJlwGFQrLVJEUTTzX7AR4sXUprzWHuSy
         1oqyFMIf4kbMadh+xRlsNFrsyGM70cUOC8tdBN/SBJmqv8WB8Y7kkojKBB0MFiuFskTk
         4hzw==
X-Forwarded-Encrypted: i=1; AL+hErHdZdJSfzOPhWeHqdeyJgxmBChmO99d6mah2eYiI+3jgD2vTsWciwtIqDsuXdZR+YUWGhgIak/oamKU/glK@vger.kernel.org
X-Gm-Message-State: APuU4Z/CPmbcM4LopWFewjFzwFyNPkvRHd7/b4dey654iMt7VsJh3yBD
	beIOgGswAF5uIoatWhcaRsSXaPXVvBHWo/+fQpSPSLYV2GXxMbNN+E1ewu25b+q2ZAaI2dhQjaA
	nF8xxgfKr8MLdj02PpKpK9GYAdHVtTQ3Td94hOqFt9D8a4lU7IhMcRxmFG//v1qaElTKg
X-Gm-Gg: AZFdTZc8ANoYx5iFDz1wpMYJWe3sJuucxT8OQ/CLcLZPgVCGaaxWaf30ZgCKoSZ8RND
	RqG8AVEg9SyVhPrk5WQwi2fajk6wf7MTkFu2zwz4uhBsujLDbBMnC0VueR7fjyCPyKq9Nz2VEwY
	MiRkIJ2O19x4RuhKp8SGK94boNbvn6GoBGZhsfO4gdWW62g6ALM38Fri456T1cSSZ+IK8JTrDRQ
	ETGU7XFdqsSMDOjKTIyuTtai3kMBuVVE5fUq7tpgu+TQazVlDu002NtcKi3xkHanGD2NVkCRRQ7
	ELygEiZAnPaZisg0+MNQmN1kHCVjsIO4F6is1aBATMvpGdsNcEBHXNZMgsh1vD3vHdwtZqL/VV4
	An+vPqOSl91VJZiA0btD6/XfI1hh3BTvEyEipTShMmhY2M1fMzxvYbTqVukfmgxTUCL8bdg==
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr710643241cf.0.1796202618201;
        Wed, 02 Dec 2026 01:10:18 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr710642881cf.0.1796202617757;
        Wed, 02 Dec 2026 01:10:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1329673066b.73.2026.12.02.01.10.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:10:17 -0800 (PST)
Message-ID: <f961a479-0ea9-4224-b76f-32e3b5950457@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:10:14 +0100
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
Subject: Re: [PATCH RFC 1/2] firmware: qcom: Introduce qcom_secure_log
 interface to display QTEE logs
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fe07b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=36rJUEYUbTc5H-qeevUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX6EEgXimnqsLf
 Czw5Gqu8Vwfg1xLvU9mfyZfkEbSCjNTloTD9oXzpTR9cttQ7VSBt688BWmtScv7nLcooKHRu+R1
 W+fthDas1rUGZ2eeXEgKZ0HhE8ERXP8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNiBTYWx0ZWRfX4c3ipw92SFT9
 mHwTbBG1Y0JiJgcr78imWAiHPkHqlVIfYwF/zDpUh8G2M4dxfelg07StT1IYKlnCPaOJNzYrWfn
 urjDYBCI3u7Xm1gruY+1bPdjScb24i1CxUvQCjTbyxA2II5QbswhEocJr5AMsOpJWaWpEJm+bXr
 v2YR+Fgn3Sp9LrFuFJ4CqwNgrUSrBCpXanoYZAOrzr1rymxtNoIjLqRO5pkerShUwuYKPNroOxB
 R3nNPM4zdqL28jGkjjc7z/0sHs3iCE5/6fLlVScc8/oK+Fll3XvxBl5g/34/fBRMfKFkKw8EpO2
 NVPFBwRJjQSSqKMbOup+J9ICeqxAjraSoueAqZpCNxMxm9c97N80pg9is4bHfCfpkX/3wwW6n78
 DkkmHNu/tLliYdjasvrhscpxq4CKL98NpDGQIYBo3wjizb9NTKfS2qXM2fW1+M27XB6br0ztbOv
 HZZ+DcjKbJ6be1T+GZA==
X-Proofpoint-ORIG-GUID: dxBBzE7tLJDSgyxrC5DzyWyvgEDe-QRY
X-Proofpoint-GUID: dxBBzE7tLJDSgyxrC5DzyWyvgEDe-QRY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020036

On 12/1/26 11:33 PM, Kuldeep Singh wrote:
> Define an interface to basically map TZ diag ocimem physical address as
> per soc family and ioremap further to map region for userspace access.
> The ocimem address is roughly same over targets(few possible values
> only) and hence, maintaining machine compatible list and size for target
> family.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

[...]

> +static const struct qcom_secure_log_config qcom_secure_log_configs[] = {
> +	{
> +		.compatibles = qcom_secure_log_c125720,
> +		.imem_phys = 0x0c125720,

We already define IMEM in the dt - just grab a reference to a subnode
of it (or better, bind the driver to it)

Konrad
