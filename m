Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042247;
	b=5L5yfsz8D96+r/OSMPYSua3EW2GUvpNSNilW+jXBH/Al7Kp1ViP5+FQhwjj6mhU5KWvp
	 xaAUGJkTJq5VLPTvDP7+MjPYZF1brs1IAn/rEMRoBtzxcQ1GtFQv4IoLGrQkuHaQNKh+V
	 yWtcu9xa7AN7qojADN2Mlp8vy8BpIQR5HBYWUw+rknVdT36bkyxr/Kz+Z9YfxMFZmimTZ
	 BPMZQNviOyf9neI9vbrS0mn8l9IgX2iCsKnru5IHkEhLAFvcjFTKdofcFWllPrq22tVKd
	 5IMrF/QXXwg+pVubEf+5GLR/iKRVssgT5JNgiN8+SdBOW2h41racbDQTuJ02qgdtYJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
	b=EpiI8Qz2p54bbpNg6H8xbyzdEcoKO3ZKa+NwPPAGgGlfvoxKdmt67E69CgMy2ZobSOKy
	 8RoND7vxQr2QXsX0YpyjHmfTVeZ3q38iaPluX8sMJc/alZmsqDwU5WDaLMVNJEwB7WVVh
	 WcC1dPmtcZxFal2XegfSIqHvARcnBxYdoZu8Go3Tc3CF0hODmzmIoxbaUjRLGKVbizJlJ
	 6YGLaL6YQrCpgVdicKix7QxTUUhXQ5thYa66+IZwNp0fnKFrI50QGCDp8HEmGScw2HGpS
	 bwtkehXCDfGnbAWolMjl19jvi2G2kdYJiHnPr1QujkvZHff7EnRBTgpkblciavs9Y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j71GO86Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Om/MazyP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53FA606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53FA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j71GO86Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Om/MazyP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Us7P1721319
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=; b=j71GO86YMJFpZyCC
	desQePCmD4ef9SOxdikakzow31PS6aEKbn1kub/L8d5pekLl1C0XBfc90fVNGPQe
	uVxkEcOqzjvpooDDnkaRDvoT358Y9aQKFTf+1pnQ2D38uThKk6lxedsaak/of7HS
	69ZRg/3ly2/Ijrzuo7r4gjeQMSFTSvZWzr0+ZefS0opEXkNPRc2iTucQQeGWgGD4
	CcATILMq2Gue1mHYzE4xwX39NAxUu4m04kJhja/XlRFcUDcJrRNkGfFMUlXelbXL
	kDCgxqRMP2Re0WRf7lR7x6IMS+68mHJF1I4I+aHBd07X/GbgdsH5BGoxwJHN3mk7
	RwcLZQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs6q9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:37:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93edac5877bso133449685a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042245; x=1796647045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
        b=Om/MazyPao/ScXz2hx1PfeIHSNs4r8+47bWUlao+Qzdm1dycY5OaA7ZSxGdq54Rh4d
         Dq6aClkgZ4dOI+WiGSAzaHcbMg7NLsfaiHONzipRbxQpO21XlCS5tU0nsWyXPbnrG0Qq
         ubxM6sYB0ZJYxvgP16qsbNyOr01ehSFqv1/TuWAq2cZuPBIYmtqJyXtYU8Z1G7duFdCp
         X9hn89N9eUJDudQ7dQQzpSXiyPlgjPn49eOlKIba3uzgep5Zlpo96C3RYy3p+aDGSN4A
         oWwXhEao9Wz2gu9rFa8+xfvZqm2fGRL5F2/09ggAK/eKgPGLTM2M1EwcTw3E90hOhDkr
         bdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042245; x=1796647045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
        b=kwiYLeAtobfX/k6LM+cJtR/Cs+/Uh+4wUHNwhbtKa8u7abh+BoQTbpSDT21bspfjBu
         q46w3Zt/BsTlkmZFpRge3Gxx6aaXsYYQyLDpFRaPUqp04tZkvQZAythYgHJI86kA1QS6
         ZUpgRk8j4cx6KPwDfvB/lGCmu7TgpNW7f98gR/jcs99Hrm3Qhui7afkYHyBfdQQ3LHZ+
         ZbN2pEhQ8QPNIeuz1Ry/RhI8dYb6pwpJWtrCxSForvu/e4J9fuRj4zRz49lIl9k+UmwG
         DTQAeVIyewYSpVRRif8iWw2SN+z4s3HiqqnDDmBbC5wXradUhrA+q5ijOUo65IdLp5qz
         mTsw==
X-Gm-Message-State: APuU4Z+1NTf6SNnn9ddfZB0KUUzubrFl4216BgJUgfZg2GXcCNk/YuFw
	Rw4/eZYxHd/37jerLpCsNBQ7d5hGu14hoIclJWbCxaLkHGh5Tz/6K51iDjHbKdsEs6L8N0Smz8E
	LosMSRY6uIZ5jPpVVFQY+lMyfeuw6nVwplh0aYGpXyT6aYgYAoS8J0U9ocS9pZLvpMHY3
X-Gm-Gg: AZFdTZcqabdHljkT6/OgnYCxe44B+84462lYLvzbUstyQju0t6Kun5XXoZzDm4NkX4e
	ImfV3ue39MY68QUdPndNnUWks82mWJQ75qplPk2m67C6BiDQx7569d2MRKN+2r9EgUnfKTvI301
	o83X1g1h2e1k1E2jyrVU5DpRX7sUGMfUsqeM01PLfcJ4Hlc+y9LCFwx/ye922Ed3Q+KTm/vYCRG
	+2vSquCcOq6pxOTrsPVkalFCA/L4VxU2mFjI1DcNPwl5u6D2H4eSULRPM4SR1nj1m9Ryf7AEUGj
	WUC8k54Cz2DiE3PihwXjxLbGx6rOanjY/gPKIQqTBobdPt1SNIOnsL6K/EKBody0RQy1OkbXLtQ
	eYvy2Qb6/8OGgu859inQlvrc5SxR2ArEOG2H4KXeZFzAmwAqJxJBclQhBkZceoSdOeun+dAY=
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr450462666d6.1.1796042245036;
        Mon, 30 Nov 2026 04:37:25 -0800 (PST)
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr450461886d6.1.1796042244586;
        Mon, 30 Nov 2026 04:37:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805751f4sm87326961fa.40.2026.11.30.04.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:37:23 -0800 (PST)
Message-ID: <8de59ddd-c797-4b34-886b-a76bece2e2c1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:37:20 +0100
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
Subject: Re: [PATCH V2 2/3] arm64: dts: qcom: lemans: Add CQE register region
 for SDHC
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX5o7wzvYzE7CY
 IGsiotgt/+OMnnsN2CRgXVPrMovvCX2S8FhLYxLEhfmTNwSsJgzwAOfygtMey0hqtknQO4yhd0+
 Q7h924q2bqwhrPKqp8JhIT/MvMCpaNo=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d6e06 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=x4N_RB_AA9w6VKicjzwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: VEIGjmRslHr2yyR0UMqjdcpkky5Ey1sg
X-Proofpoint-GUID: VEIGjmRslHr2yyR0UMqjdcpkky5Ey1sg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXzH+DfuirlRLU
 wNqg/FSFvI1vCLCSVOAdOLETM2nbmNyoiC2KjNX+3cFwh519fA6Vz13tDWlqnTaIwllAmBHjdXu
 dV+8vEpZJN4e7YU23G8tPqFuBwTcppHAzTUXS4DgOxns1GVzCE3PCmea1SeuNac9lJAx1/JjX9o
 4mqu9rXExm2m1Y5fc1BZWoW1qJ3I5j0dLjj2nb6CnJK8SCB18BMEyJxONG6QzLF+IOQ3caYn1pj
 unseqkBXEDMXcjqzxeC9ktA0A7CBE2dJaZxQ/pELGnMVXZKBUuUJG9SGwEFuLNTpG7PshDrVlwZ
 89TGw63sZaImL++GwCNO9K+TEbktZIG9j/gGbNJAzGzCh7P7KwReI7OSl/fFfN62haUp7DAC91f
 XUiIaCZeYHhdEtVeQwbeD37qVk/+TSYVXxWQs2w88w6jdMFeX/L8zAjHMe0cbGNBcy1/YO62llU
 d0dnnjQ8UAlyKf+oTUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> The SDHC controller on Lemans has a Command Queue Engine (CQE) whose
> registers sit in a separate region after the host controller registers.
> Describe this region in the sdhc node, along with matching reg-names, so
> the sdhci-msm driver can map it and enable command queuing support for
> eMMC.
> 
> The controller also needs the XO clock as a reference for its internal
> logic. Add RPMH_CXO_CLK as the "xo" clock for this purpose.
> 
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---

Needs 'Fixes:'

Konrad
