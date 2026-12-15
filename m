Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338127;
	b=YIvF+CIVU4Q5CLu5i902JGTbGVZcjEAFE2oYrG8HSlvx6HCdAr4NGei4W40vkiKrzupG
	 me5Tz9o/uqJcRNvQmP4+GBB4eRIWL2zi63ZuilIuQBsklQ7tW4FXbaORErxRit+RKOWyJ
	 Hjioj/tmq5r4bgNsKs4xAAgggzf0szEMclFe9t64x5P7masr9LoVNmdQzrF8ILjbTf5EK
	 76H7Z6AwGPYZoMCiWQehBTOQW3hTcQSPpXZlrgijiDmtaH09RGDn+KeSsF7TskifU5jd+
	 vu6PSVRaJs+9ts8kCLWSRN30deE4zI2UdD1N12Sf5HMwr1CgCth7rFYj2CIXGENNLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
	b=vorTm2h/hGMeO5/ktsPOw3vYVkbCuC8dQlEmkl/W/KFLAjLEku4uK459J/YGj/2xuEGw
	 IZtpLbveUZpwD7K6ol0U/Je7A0xKHEcoukDytfazKqZZXZZ63of2wOzgUaCLjGZhdvxYf
	 n9LygUelPFst4JI9O941M7Fxq17UeBXCZx7noLX4QvTbNwQT6alf6dUvpsCnVs5L08JMg
	 +xhe1SVE9DHxWuX9/wz4Iv48VzF9yrQd1jYy1OwXifK6HqZTFdkMx7cKdHlpP/tleoLWA
	 Q5ZyDs/ljMmr8Ur1m8AVq2Mrh12/QE18kG7J19bjXx2rlN53HFd5jpR9PLrMCEehgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB28606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KyY14D1F
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFCN8Bj4173217
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52akk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e6eed6e76so17816531cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=KyY14D1FH3NCcudne7YO06aoQrpOhBOUnurFKC5989erMglGGP9gCGa4dJVe4Do5q5
         ZbnPu/jdbXVzgC1taqLNOsXhcKbLkv1AbavZQlqbjTOu7DUwiYIi3/rupEqHja5ob/yP
         vDgN7grz9ZNWK2kWsX33yE9jX3O9Kjuoqi/TGKj+lKhFP9oO1hU3p0vWWewfxCS7gBN5
         fWMRMtxgKeBFMLprPLyZibNNIPrHwvn/HRAA5X3131pbJTnicHjsA9dT7jGa2jxg4M/g
         sEl8vSEkb2l3NP2c8MWHhOfi+g2DF+EUfYpGnCokjgfBxj5pOFXyoQ8P8IjODMzxY6DM
         lbIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=gy1RhZbGUZCM+eJ/o2uFY1irs+NHcg/9OinUNz9DBYxm58/MJQtBhABzw6yRRClW6U
         A2YG5Kyh5ca5pTVGnqh63bcKJ75EfFvaDcmeBJOyE80W+cslhLoZ9y5BQICsB36OI/CV
         JibhZ+mYsXchyxEzODwEJc5mMJWBqHevgKq8d7Eg96W4m9VHNcpqKSYKzaA1oaw308X5
         UGSW1/RKtAh5nCVQ1cw950/ZRjpZZ9Q3Cs5BVe+FwC+IpQUvWrwxue5vgIzVhIibh1HD
         R5yY9EX6JzmwnZii4wIKkpU89NxpajWAaB2xZwBi9RofXExtX8S/MKcmPxD6pedixvOg
         3VZg==
X-Forwarded-Encrypted: i=1; AL+hErHvNBtv6isuoKsswnjMLFeQmmhfaQXnTTvU/fSkIiK+m9o11NLzF2i6NmXuZU4khcrL/QsPk6prnw5gWrBO@vger.kernel.org
X-Gm-Message-State: AB4q+uFyX9jegal6WNpU3RgYxIjgt652NoTjZs13zkzeOpznDButTiOb
	h0RAEv3P3ygfNbByvBW/IXkxNvActIvo0w98gwOUsf7hWasagInvG7R4KfD+pr3A1oecWQN3Uj/
	Cn8sstuRxc2pkZYI2KqtTNoV6wLActzP9SZ7u5TB+Q1UEdOUTdvhVz0xswTcZxfo7UNt1
X-Gm-Gg: AZFdTZdBP5BIg8M+3hHCD5gaRMzmzpUcMG2z1dM3js6cAwpxPZ/VzDDHMnWMEwfaZTS
	AQiwP0dhPpRI0iORJ11YR8f6JN2ig6C6kglPHgF29U4zwyVWFjv14LrGaiKvVj9YsmJnlTvq5b5
	OUuuGg7LulCprA9HvEbyfoe/1Mk0I+kLp3+LzqvBQLKv3/k007uAdFJ46ZaurQmALpVyBb6GZt6
	5QCYpao8zJpP2F3Bg1lGGbUJUl5q1OP4f9YDGSz3I5NxSMQNaOEM9we6JiVprXQHcQ8DSRPoPiv
	pF99VbZdde9rGYppIXjc/orasHqVPRxKgkHIyWcuCKRy4isxcN6+cyu03jXBZYZLI0x4MowgMkg
	bpR8tlWoU+DD1OBKqaID56DHtXDd2vbvuTNMu2Rk7BD+YNii+QDOc9NzHqFvaRUPhvTdZpnOJVA
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484051cf.70.1797338124777;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3PKB4Y7evanU
 wdbIwobaK1qGb2XIjTh/3zOdJdnmovYfHC3oHVlj57WpZKcZ3viU2mM+ZfVuOCwfcjvhUMUyPws
 Z23RhamIibhWE5PBk2RJ+m8hctJIuFHOagLSByfWzh7LlvBGZ9c+XmGLe4XVgg2IyWgyjIg9s+t
 h+wryW1v1gA2HI9LXUO91SAPvhs9WdLdoHj7tPk9FbDytqlI27+MiB8kO8uXrLPzDBtOPvjuOBX
 xrp0jrai3rI+ulkwYDfsYQtqyy0Jk0MflwPoF3dvjz1Y8VSM87gr5jiENKg7BfQXIEL0epS/JAA
 FP1aQNoPGpocYq+5jC860YgjhwY71iTVUuc37SG13ZTVevOKVuHCQirQA6BpspAb4f7bIceoLGH
 ForHAIyjmQ3Kl7JHh/GN6L1qa3/Dn+bkDopUfqKFC76eHweel01l0cTKTT5ehowhrBHIrT5d6mm
 Lf7kmKttdKrN5H4UFVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX4i8Kj2o40pPJ
 UcYifUq3YFmf+ifuVCSQ7ZwCW3bdwZLmhtLtxx2R1lr2qEl7s2eTlYBKybfG9bTj1/VEtswOcnr
 wxx4R/dpP0Nu6P5VeMwypvrpxU1bfj8=
X-Proofpoint-ORIG-GUID: o7u72u1ftnDVh1PJW-faU-4uH1E3B_iJ
X-Proofpoint-GUID: o7u72u1ftnDVh1PJW-faU-4uH1E3B_iJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
