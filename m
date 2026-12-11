Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997243;
	b=hbotgOal04zUHIXfTdqz0TNvZt0rvMKgEDvW9Zzj+j2ScWoLb9AMzvPK6rKjJzKntIJd
	 h8AzkBSjndoymN9wG+M4OTZ/RxE/sRjLOnzUjiH+eVt1WuyBk6LBFUhQFJopesTZ0szAS
	 v6hK9WudJqDUSOmv7Y+bnWJbWMaSkI74ciHQJUbGZ4jVVNH1JPS9XJuq27yQt8dqLTZHs
	 r6jIYWt+jgm4wmU+DJeT8s0T+tMnEXwhCQjL9jtoeIMHI+QRWXBeMBa+vBpsKSNnyMesR
	 175dWEzfHxWR+iZPgJWczhoUaU47+zWSa/gedlbskauAlG3+VJNm9/DoHsde/mH2w6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
	b=mcWsH7o4gt4EXbsoMBizI/y06BHXnskSZmSKMVGoF/h69mmRA/yeptrnWMHWDKq1hOTB
	 A88g9KkKXNINT/rv6+og4iLPaAsDgtjokPUoNjJnbgC2K04OmLmbjOT9kolDSvDVQ2GmQ
	 JZhvjpU7OkXmi+aodcY/1txXe/HCxaWKVnEs+tHxUnNnyatqLbA5RvNn9XU/JxWiVCduN
	 AbpjAsYt6rF566PA1XKQE7Mpk3JLsVZDL6oEI2tmgNFhD/JterUSUe3RjoQTmOXTp3ueu
	 eSD83eU6xev0Tk8qF2go5SLXFAWaXaaGQEXSyAhj2Auio6J42VkYOjbY40xQm97tqdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkHwF+GF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="H/4vWhDl";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352C1606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352C1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jkHwF+GF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H/4vWhDl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGZR3115512
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=; b=jkHwF+GFM2btWiPs
	UCOf/mGof60Kuy85cc/OZct6r2w7s+GGdP5y/ynw6BfLtfouvZczxk0E7YTA3JJG
	2FFvY733lplTDwtGdNsShWefhZVrZ/oLDV4nllEg2mKZFI+0XK+yGRVR8YkU8aTI
	8C9tG5qjk4SCADf6i+j4xQwD4vqwNKSYVCfy4UZWK+dORjdazpj4/FMsdzWkyZhD
	BUM9U6aFa2X27dpf7RrOljc0zF5Lvq6eatjBvca5RvG/LjIqYeQflqGKp3qqxtZe
	LxC+NBa2l23Fo83TBLpVKZ7wGPcn3MTAA0glWyn8Obkdqi2/dgd8Uv3xUu0ztKlb
	z00BZA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk774-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:54:02 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d3747ef323so39559137.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997241; x=1797602041; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
        b=H/4vWhDliiwJWvX5RhZOacK/Szj5D0+xXnAF7/E6iDEaJWSkdXlDbdy++8qW50gKu1
         rto/2n0psMnQBYE8HjacYTznoVTa0mZNZdLjHw/do8q6VtDDDTK9bc/6WtAiUdYTacVL
         qx+yNo0xmPmQlOHFnKEGRHySO70OHxz4r5X/OdAEPhdwopJQS5CWIx6gRR880VUQt5KM
         vg1qltfxDnkY+J2nCJwYRnp9ZpSI4YUnNnB/PvqAN79z2NH0pSsy/QprUY4XBpiLcSpm
         qi2NgkdddZhAPsCgUoStg5lZKewmGi1Am9CNR/G+H8ZZWjjOTgcikRSP6betGUYbwgP2
         g7Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997241; x=1797602041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzI/3tSf7REJOHWyzlM+DFIYZOuO8BdgP+SncRGE22Y=;
        b=Eh8hcnMKElvTnolz10xA9NT3sRrqmyODeJ/P3lUN3su2L6AnJ6CWdXHZXq0VdtFqr2
         F90JDILFtsGY/0ZVdDmLti3Or+GAvBpGmylSl1+NOg3doGbPBXqfmI1CgBuFP+btJXkL
         eBF2SFF/6nKYQFjO2GFa+UdKq0lSrpTs89w55jymNfxRp5EsO/6yZhZRf1PS3ccu+UX2
         2ebNBhfeHtaOuH4HA6KerOLnSFSQY3kTdQWAt9pYzDf9Tr4nkedDz4Xizi6oRLyk6DVt
         m3RMzbA022/x6pnieTq559cGpSvSVH/VGrveknzuFCmIyIA2nfAiN8v6NJXKtoR+CNDq
         UChA==
X-Gm-Message-State: AB4q+uF+zv3ZdlQU4oXHbNYEDud98oe/8yycGtNidthoAR+I00Bdu1D3
	09EYSCi+45Mmw30OZwgj94mv2r/87O6edjzg6d+m3r0/CTc2JgQRu4RigKYw8i2wCtiC0W3/Usf
	GlinchExWAbFq1A2h42ilQmaO8dNYAlQJFrUuQTS7SMzOMBQZpjeJTSaBps6sOTb3EvsHL3kKT3
	oP
X-Gm-Gg: AZFdTZdXRzfCqdl6uos0290+6Vjh8aH1RH+xwz0k+HP17JdKG1aGSpJyBgDSnBbX9as
	dIwCK+vpenVJkkaNEqqpyhwai6tCSYSrgkboTOHKMcZVsSALAmDwiQJJeZdGQs1m4qNj4pRyXe8
	ne3FP3vaXz4UHtXGU5NjoZr2bu7ptYBxfUcXgzg7Br8X0/VIGjDSEQfmwWIbG43QiYQJJpKkX9T
	Z83fS5tvGvdNNSmto/VZ+C5IaAJaPBCsNxfSwNt1K2IWB/wAi7ZWHn1HU/TnaOJzc83svY/W/uG
	pGvlWlvpjOhC6IHmsrOCWaoikVpqbVmiPdHIxXiUL2kdcaOPSeaNQf1VEpitpfqLmGf6FgjeOKd
	5RIAeeqBhPC9DkLxprMxBT4C4jT7QrWFcOh90JXeiZlviZLQVTchxjdXdY1B8TJ6mQ2lq1mM=
X-Received: by 2002:a05:6122:a50e:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f06736e22emr2348407e0c.0.1796997241303;
        Fri, 11 Dec 2026 05:54:01 -0800 (PST)
X-Received: by 2002:a05:6122:a50e:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f06736e22emr2348388e0c.0.1796997240753;
        Fri, 11 Dec 2026 05:54:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d065687csm84295466b.1.2026.12.11.05.53.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:53:59 -0800 (PST)
Message-ID: <82341f93-575f-4d81-ae06-8e6578e32740@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:53:56 +0100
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
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: add devicetree for the Seca
 Embedded variant
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-5-43d1951f68e7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-5-43d1951f68e7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX9wF2llMD736T
 uz8tQ07xyUv2qtwDRqZI3rMFDU1CFmk4lgSoBJGps9hXo37lbrrDHZ46zMOL6Xywr6Hv4F1zJav
 R0QOgbMxjyXZ7uPaQnqfous0GavavtW3l/afbxT68c+OhNJGLFB0DeHy58RMI0yOvT9Llq+fCY7
 /n9gtPhc9KnH++rf/T0V5nJ56ud383tiYVC95ldTzRFjW0zrmBbpjGrbnW1cGU+lYwOB1X48LKz
 vLwAjKQN1TVt2g5I0olN4p0IL9wCPK1dACbvUoRYBFm/G6oXC6ESveGVCb858Q3Kc5+rAFHVGov
 H2/Ej2gH6Q3J277Osb5s+3GiNCEQqXNcKGfb9R9h9/Y1stcgAIAn5lqzP8G+IcSCy0PbnHoDPUZ
 SsQUH23gexC5Z1vbtPw4UydqZBsCQgxjjsmYrPcJ2JsY3PP5O1S8xEIzjV9HGwKjJdWfRu5aor8
 kyg0lMNaBxUW8kI/Alw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX6rdbGkgrz4EP
 PwYywTPEvXihYLWBo+e3KZN37r1HrHOvUGDEQOw7DFJOy7FSlwKT204+9ErBOqJP6ILn+5v6PYW
 qqx1Aetq15WYPA2TpG4ScDokVUJBkj0=
X-Proofpoint-ORIG-GUID: Lzr-GA4aZIa52qiU_WoZ3DGeH9tcVOy0
X-Proofpoint-GUID: Lzr-GA4aZIa52qiU_WoZ3DGeH9tcVOy0
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c007a cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Sv0kMCm7tMvieHkFxUEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On 12/2/26 4:27 PM, Bartosz Golaszewski wrote:
> Unlike the GearVM variant, Seca Embedded variant has platform resources
> (clocks, regulators, powerdomains, pins, etc.) directly controlled by
> the operating system. Add a separate dtsi file extending the existing
> top-level seca.dtsi with nodes representing these peripherals as well as
> describing how they are wired up with the already defined components.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

[...]

> +&qupv3_0 {
> +	clocks = <&nwgcc NW_GCC_QUPV3_WRAP0_M_AHB_CLK>,
> +		 <&nwgcc NW_GCC_QUPV3_WRAP0_S_AHB_CLK>;
> +	clock-names = "m-ahb",
> +		      "s-ahb";
> +
> +	interconnects = <&clk_virt MASTER_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS
> +			 &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>;
> +	interconnect-names = "qup-core";
> +
> +	iommus = <&apps_smmu_0 0x1400 0x0>;
> +	/* SE DMA coherency is not proven with Linux owning the SMMU */
> +	/delete-property/ dma-coherent;

Just see if it kabooms?

[...]



> +&tlmm {
> +	qup_i2c0_default: qup-i2c0-default-state {
> +		pins = "gpio111", "gpio112";

Please sort by pin idx

Konrad
