Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027753;
	b=Rlh0HXxzFHmDZvDXYWpgQc/160Hp7C1YluyLBkA68dYUlbkb9Eh3iCAhtMUrTrs6hXjH
	 sQv8jwvAY/fgqWi/Oilf2BGGvVlBjHkbVhZ6JD66PdBoC2W8SxBsIqXfoszJ8nBSGrdI4
	 3/O9WZPEo65iQoP9gl48RA6Rmugs/L2/SCw+Yss+NKsrrg3PwPk5r9gu2OebC/VXuGsDF
	 OxtXq0d8ogIhmlO5xloU6E/airZJx0Csp1sHOqATKoqWDR1b+fV6yP9gQRH67oKVUtE7W
	 mxeEQCq1kpaJcyC1EwbxhqRWb2HmUKcZ897LnsVwNSWF/jx0w2NWuY3A0OWsxL9eK2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027753;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bYkZh9aZ91i6j2Vr6COwWGSXP9ttuH7mZcs2m7cSG80=;
	b=X1SKQFGPw25BD+OHgbCrriq9mYu5R4odUoTBwZgAKM5k17soTPziJhy5Iy1Eb/aUWDyf
	 U/GG0AdPLtNmyj+B40ujitsLmMjPl0Df9o9BAAmoarsfM3l9an28mUMIb5OdR3eQ6ZqmB
	 vyM0byqNkySl4DRKDt1mj0KS0ySp2tGI2epfLqQEf44U2BQ7U2eLSVPrLzICqHKttsiX4
	 agkUvKYs2472Oq+yMd7J23rO5zp0QG3Fw6KlgRTe7tFLI/jRparMv9NV911EXpW4qO8Bw
	 JFbJGv4olHPqc5zEUNUXEpazhsSS5+OfhBMyoo6uUbn+IXwuSZIV7xYCGZCJyM1TAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSJ90CPD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TsA4xe5M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC4D606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC4D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSJ90CPD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TsA4xe5M
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7DeaV265123
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bYkZh9aZ91i6j2Vr6COwWGSXP9ttuH7mZcs2m7cSG80=; b=YSJ90CPDQvJ8EbSv
	ITj6a9E7uFdEyGh38e4lnxSWzD6j2K6uhCg5pWMTefhTxpgGuE2Mo/zXayyqIlo9
	19U+2gnhZFK9w+sDJARl8fUq6kz1TEKJx8V0hXkMaPL42W+XPbMQnVo9L3MNKOws
	+rGtQXwTFBKeisigJfEZOI8oC+AFRZtYaKAQXokl8raCHxGE4Fv+SNaxbPr8ePTX
	eqvF5ooyPUhJ+muTEG0m+PGoPA5RaUsqY40d6gLba0uJt7X9ksbqhUmdhv/DYRLU
	haiU1oqvMpy3TQhlEYlJ2Cy0h8OLkBPhPSoaQVpiyh7MwutvTwAq2ITCmAJdjUH0
	Zho9cA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrg9m2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:35:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28546311cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027752; x=1796632552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bYkZh9aZ91i6j2Vr6COwWGSXP9ttuH7mZcs2m7cSG80=;
        b=TsA4xe5MxKc2RGi6spvP+H1AFuNk97nPRP3ssGwsfeil8M0Pfftd5GaZtKPy2q+fKU
         2BEH3Bw0vwspI1/Rcsng6oc8+ZOliXTYJhnpzO8GkRwPIj1el5GxEOy+E+xN0cDXzW3M
         fo36NZji5i+i0D/4UZYkhDBDQ2QtVcHw6hT8pjljd3z2vpWzqYclQMfkrhz2ULBLsCAM
         QZaG675PlGaBMRY2D/sO1qeCVu3gHikgLFI1vncuxe+taSckGhRh50SHyT3xeFAh1d3H
         de+899ZkUeOVflMj4VhZI7zoXbNG0LxnzIGmVDwyhS7dTDLXmeTdw/EFnnf3A8spezpb
         VfUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027752; x=1796632552;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYkZh9aZ91i6j2Vr6COwWGSXP9ttuH7mZcs2m7cSG80=;
        b=F9PJrOqzpasYfGiLORkGwkKBrf4NnOZxH1VoKdRHEsjMsYlIYpO4fU7YxzGqR8E6Aw
         ybpJ2ICI2rJAhERZhiB8tJkAail0WEmnF0BlRuUXNhWhFhieUYpjA79qdCZMTqtzGnOk
         dpTkMZFUyItySRHqak64VekH6iC8BA1iiNHt8Oun8q4gmplOJ0a5TKQPvkTQPXNKHh7K
         E+BXjrvD7k+aDE+d29yrABntz9e8/pdtO5hw9eJR3PgXD1aao3SDQzvxrCIaQ/3Uquug
         Hk4ZMCL3j7fOKybt4195SqI8QfIcwWLnMJDe0csybE+o9recBWkxhz/+SRVyo28NcG4l
         mQsg==
X-Gm-Message-State: APuU4Z9qCiOn0pMhvRKBX81dJYuu/7W8QVl/FlBf0V+yBfFRvjolDC+F
	i2D/6YsaZeD6eyK0zcAO4B4nEJPwd1hidH0drppDydZTX44rJAyYq9sJEQmpJEvhgmLR9TBjaLA
	bLJzew9Pht1aehn3Q/lQODi5aeGd0AE75Oz7OXFq7SxVIimJr2B3ebHtYtR5J3Jnn1R06konynQ
	yK
X-Gm-Gg: AZFdTZdjoB+dgbVcCiGeMIPddO+22VG6oocRu6f//CC6XcL3V41WTp52logYCo65+x5
	uyhor99LwOM9GyMs8TEWfXLaZLpqOqhFS6ruWxS3ZPV5rpGh8DKwNjNEOrMMj94VLmA1J546k72
	senuOkQKkfaSFEtxox95eaKnlgX91orgFnzp4AxlalSFEfSTWqTJGX4q4m19O1uWORHjWBfQv7Z
	nXa9i+gQKy7q5jZPaQYBRYE9M1h4j/jFuUNg+cfbdSQ7TQ2pYsPOydxSNkjDqwPw2t39902tOfe
	u4lQXXNdL4fWTsOHz42MZdB0tCjg4lp9LZKe7rqJUIlPmUP1QNG94KZltCHDNAoWvoCqxBS0NN1
	tQqIgoUhgEqvit8CPwrC54x9iPqAF/gias2/ZK1a6BT5q2sDqaHuHsnbJ1BnMArqMkXX0+dc=
X-Received: by 2002:a05:622a:e2d3:10b0:538:40e2:ba55 with SMTP id d75a77b69052e-55d767ae0f0mr547737241cf.0.1796027751730;
        Mon, 30 Nov 2026 00:35:51 -0800 (PST)
X-Received: by 2002:a05:622a:e2d3:10b0:538:40e2:ba55 with SMTP id d75a77b69052e-55d767ae0f0mr547736951cf.0.1796027751331;
        Mon, 30 Nov 2026 00:35:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afdf022sm1121565566b.67.2026.11.30.00.35.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:35:50 -0800 (PST)
Message-ID: <3b8bfb17-d8b6-4c2d-97e7-40d1f181e44f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:35:48 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: Add RPMh sleep stats
To: Navya Malempati <navya.malempati@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-nord_stats_node-v2-1-2ed355718ad7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXy5MAj9uN9xqY
 g1i5844fO3nvzBn6wX35oIYV0MRyT7bmAGUXXn0VY9p6c6kplE4A/awdie3nf0/3Luejaen1FrW
 9eidp2spvEHLj/icgmeNxL3sTlwogX2n9nQ5SVisD9WBBjaSTb9gimG50x/4BddMP+YIcQZ2gee
 fJNyesAPvNr/eInY70rdsHmtudFwlten+1FQSH2i+XveTABTT04QNtrjfgYTUmf2tNW+OwbeO5I
 TvCFvsS8Ac+2LfEIJW2xpcXGjSuVUM+xQyMePys1Xsekklhc9eew7E5okmKgCA86+tS/IcilEnx
 UhDlhu48hJjTR8z6SmzoyGQY1Kh2jSTceiRlTuJ5X2S4NocEXC5DsQhh6EUAdIyRAeRCXsXF8i/
 bVeEXoh85UXWb8J9gc5c+tgAVCX9m/fHWEChi/jb4rBL/+dOjBFNR9LYhcCNv2qu2gHW++EyKHY
 JTo2V7FvS9JyjHDUwvQ==
X-Proofpoint-ORIG-GUID: FvJ41BWomr2-23GWXpTY7KW_hwra_Qz2
X-Proofpoint-GUID: FvJ41BWomr2-23GWXpTY7KW_hwra_Qz2
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d3568 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Q6X3Un4XDUu347UM1moA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXyj1gHC2YT4UT
 MZwVbJG9tADPbZ4+BV3X9O8zT2behkM8XAl5+5aiIxCWiEgnwvpVfYMy/UGCMqVSJnYIToy9enq
 pZJ/iyRR7O4f98DEacSiwJZcKmqEBEg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300033

On 11/30/26 6:10 AM, Navya Malempati wrote:
> Add RPMh stats to read low power statistics for various subsystem
> and SoC sleep modes.
> 
> Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
