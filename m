Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260746;
	b=0lI3mxNPE2uS8jmnlgwSmLOJelS3AxllAKVEPTRa64kibb6PjXEfaK8S2Tj3Ny/n5jS5
	 lxUFP5PtZzTx7qHFvicdS2ad/A9C9bPzGD+0m1JaR2Mk3klNqu/z2p5eAEjCaeD6f9EFe
	 veATjENdp3qCZLmTPXI/6rVVyGJ9stD0IfcEnFmyTOxPDJwn3MMU1KDGNPhrSbqrLLOC1
	 bM0bYjt8DwiyUqQJyBstcnlvbMjKZwJ1an/JiZLYvhBvRerY1GoJSvs62VcfYAD2PwJ0o
	 N017l+AybVDz5vmn7SVfxMi1HE32n0PY2IyRlMUtBpLdkDCmR/5wvOOaeGU349XjVMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WArDfXJCXvegQbU7dB9GuIRjtqT8X1ymj3Bpv70uTI0=;
	b=HIxRV9KFZxnRplv5uLTPjbdO7M7URpi9HFH0qS7vdLiLCbz7V7PEANNncWLlShSSW9mL
	 B6vE7A0kWOI/+e4lAmjVjR/m0nEr8fM+MYOobuDVG2QThQvBSc2YzQr7bQbb7g00t8SNx
	 Ud702Z3qJ+MVPjJCaXqsv1sz2Efvw6lRS4qI2LAJghjCJXXCfhmwFGVWOPvSw9USfakZ4
	 sVNBeomlEnuHcQ2XDtdZ2Viy1P+G/82EeONuLXd+GV8bVxOsNlF+tb7i9WEbavGwX856f
	 kc6jH3GcDi3UcnUPbI+Zz5o8Fko1ZSfC/O1Y5F7QOY/NTzbAqKdnsa5/DqW9KhIXVkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4Styd7+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NeaGqmK7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0FE606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0FE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4Styd7+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NeaGqmK7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtRq3637050
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:05:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WArDfXJCXvegQbU7dB9GuIRjtqT8X1ymj3Bpv70uTI0=; b=H4Styd7+o4UmWtpg
	PcH/yBNL7xGfYhhk6KLeWuVE3zzj2ZMlUJF0XBqn/hj/OWdukH+1k9UfHcfWRkcG
	7t3FWfYQ3yc0FV0kit35OUbNTfBaym23dNc98eXJPGwcYkynn0BJPRBAco0JOEci
	zVFuc6G6TQzNgllrdFM/0s1PzJIxB7KlWDgMCeG3BCvjcCzEvfoG9/+82zh2OgAX
	pUTEJ5t0JrCxTklFSKww/vKLYTXteDa/TTWGUZJV0ZjQRVrToK/GYwxlrRIqwdIw
	vqwDx/BeyJKj9ZSb0UZBcvzWn6taBklEqYUPyBAZbF2lW34XdSHpDQKMRGgOPu9s
	Q8GX5A==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99c1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:05:45 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4b74253ea47so457390fac.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260744; x=1797865544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WArDfXJCXvegQbU7dB9GuIRjtqT8X1ymj3Bpv70uTI0=;
        b=NeaGqmK7v1uP++W2cY5pzkbLaHUzAbPRJLDG7EuFIAGQnxWLmKPaf8ETStQ6M/tb/+
         8pJV+IIGusWZ/itCwIkMTrBLrhHjlD0B2nM8zdK8PNGKIBODUPCIKb2LBjRP6jVI1ntj
         U6tceam9BGqVyshn9nFfdwk51uZ9FmpFX+sLdN/+XQ5eF9iYZsenKaKQB7oRykkyBySh
         8LrtT3Na7NvnQrVn7Ox7s3S8XrPrQRy6oXZ87GkV+vAZgRKvakoNXEATpuxz21JtOR9D
         s1nMH18mI14ZWfYMdg37/ckmCyOgT3lFGA2m1WPJXnY+dkio5omwb0nscUDHHVSI94Ng
         vVPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260744; x=1797865544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WArDfXJCXvegQbU7dB9GuIRjtqT8X1ymj3Bpv70uTI0=;
        b=st0ZLr454O+MCzNsJyzjX+mnwirhGwjrSM+GXkWpzi2y67TKJG8bzh6BP1UfbMGymQ
         27NG0lr2dThoulMd7ksRgzpEAH7Hx6J8PE1gbTmT8zGOdu4Rrw3RK1zToaCBvW4QF7pV
         4f6fzwazb/5eAHt9KihriqQkqMSvmrUR/XWZpzBrZeJ5ZVZc9dgVwflXpvdmQ9bFbiVc
         UNYtSOv/8SRK6ttxx8Wg15eGOfaDDnZGmbDE6f2yzxCykGwkvoXrj4/Li9IIRDqqCdiv
         g36rzsJ2opS5sqlk4A+gysdmu++6KT0bjkv8pygJuZRL249Irr946nO+y7pduKuR1bXb
         erDw==
X-Gm-Message-State: APuU4Z/zkzQ6YqkYOnAAJ7I+9ZCfIwaPI2WXdgrlufwAIZ5yHEqefUZC
	LmVugTrOO0HgfVHIiNO2eRVesmPu6oP6ydqk7iA8E6crJPjuih7/C81C1KcryxMNk+dtSZkgowx
	fCeZua0OizOYHPwdHfwNBN+Lnb940LMxHNWSG27wkkC9ukrA+yTScw1Ggu182MOieqmNP
X-Gm-Gg: AZFdTZf0ZFcmFy4ot3plMZA5+UZrgAuZ1WZmE5sP+1Kfr5Y73QrU9dO8hsEWFeNOzyU
	1sZifzvyr+Jvkiz4dlhGFazf9QYxv6ea0M8pvivypLWH2GMyCZVVcSXzqxCMtt/EmqTht+PwFZJ
	pvv3DbE+6mn5WMw+Y+4DoC/+gxo71Oku5XrWhfV41OOpTsYKpSsZ5JE/zAysvMJuiNpV3Hd5Jke
	DQkDfTq8chdrp2Ysn5NYcO9a1Tcxyc+h6lP5tHF865X075p42JNrIdZOrFqjCRd5Rzteya0cBn0
	fDxqlAe+1zS4K/6PJSosJPy1cXUAWivC/FqsBWDES6AyotI4pkYdbCX4O1J0DJ1FawB2zenhCCx
	S0oSZ6L7uDyUzOARF84GPYUtd3Q8M8HwBV8cRjUM5p91fQCqPdusJOQ+kTbBqfCepE6SYJis=
X-Received: by 2002:a05:6820:c7c9:b0:71a:e6d2:1e80 with SMTP id 006d021491bc7-71c5b343e3emr9724798eaf.2.1797260744189;
        Mon, 14 Dec 2026 07:05:44 -0800 (PST)
X-Received: by 2002:a05:6820:c7c9:b0:71a:e6d2:1e80 with SMTP id 006d021491bc7-71c5b343e3emr9724753eaf.2.1797260743783;
        Mon, 14 Dec 2026 07:05:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a407fsm189367266b.36.2026.12.14.07.05.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:05:42 -0800 (PST)
Message-ID: <da5fb882-da15-43ce-bb59-b93b626bf653@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:05:40 +0100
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
Subject: Re: [PATCH] nvmem: qcom-spmi-sdam: register the size of the register
 space
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Sanman Pradhan
 <psanman@juniper.net>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org
References: <20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b2005c9 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=rX29CawqZAXVp7K1le4A:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-GUID: KIrB4OF_TOMLSn8QiTVa-N9tDePxURJJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX7LtVJWUtFg/8
 RpCoO71Pz91KPCoCp8cOQn5BbZ2gfGN4ztuF8SSRPm5AE3DIIFiNJRbllRzLHYoU8GI2v0gUN8V
 Jfywa7k9jLaT96TPlqYUtKNWpPoZCbnmMOmwtVJoLY0zehrv64XDSo14ur1PTnmEFy4O0iN25wh
 +/p/t8XF/nULAqhGwZBdwSOVHpeq2irvLevDqmsgcDTnRKTeTxRC3Za0tEKdb7XpXDXVaMg5ZRD
 2VJ2IaRx3OGyoPIUwGhE0tBhH5fkC65qH9P7cm9eqWmMZvov0+xVavo4vqtwB9nLxdVgLwDMzmI
 GTNZYPc6fhTgank7cR69SBTwobZwqxeiuRVYMvULCAcH0Do5N3qCacTnKcIV8Ec9W2YhYqtVJJy
 RrbK0k5+6v5eMq0CSrx+QQbVvlLr0Pzg4d03sUX0thq11Wg8rh5CV8MGJ7B8HxdIa2XMcNnQ8pn
 0fxk+/j62o9VxIDiu+w==
X-Proofpoint-ORIG-GUID: KIrB4OF_TOMLSn8QiTVa-N9tDePxURJJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX98vGSpYg5n2P
 bqCxw9px3dvdFil+im5in8bN1S88qEQE70NgWqOrkR9vJ4tfNf+tUEmpgDSSKf6ByTFMxHzfIEz
 f5HBalJi2FWtdw9OkP7fewEuYckLPM4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

On 12/13/26 7:57 PM, Dmitry Baryshkov wrote:
> The LEDs of RB3 Gen 2 don't probe anymore:
> 
>   qcom-spmi-lpg c440000.spmi:pmic@2:pwm: probe with driver qcom-spmi-lpg failed with error -34
> 
> The driver registers the size of the data area, but uses register offsets:
> the data starts at 0x40, and the PBS trigger registers are at 0xe5 and 0xe6.
> Since the NVMEM core checks accesses against the registered size, it rejects
> the trigger registers and the last 0x40 bytes of the data area, unless they
> happen to be below that size.
> 
> Register the size of the whole register space. sdam_is_valid() already
> restricts accesses to the data area and the trigger registers.
> 
> Fixes: ae35ac13e1a5 ("nvmem: core: reject reads and writes beyond the device size")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
