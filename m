Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227546;
	b=HjdcRGITIrJSFyKk/gAsnKM0DfI22hSRIG0+xY9NKHiu17dg8B3LanJ5KNeyk4pGIlYr
	 JQiugZ47fs3OMWDV/G+SAc163y90S+sC6dZ+ftHEaf3Skxa4izzkD5TJbXu0O6rBBR763
	 JY2Dv/Cyh3jS6kVLgFDoEIlII2WoEx2ZJCygG+RyvxIlTXmPWbvkFN7AUo30wqzc6ZNc5
	 3TUXuXGjOjtSFyu+HSZC2NUWhWTnv3No8GXJhLiZTwM+l4HRvuQSL/iJJjUPayCKxVwfS
	 5sG/66yYnr2g0rJ6CCV+ZG/D7/RQxgYAZKsK74SU4EIOltFO99HmcW51ma8cD+2rJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
	b=M6ivNzUzwjrIdZvm25LxSJt61HslxqvN8onfU+/TkMrriK2s+gJ7Wop2Jjg5wWVjRpOZ
	 tRkR/SWzs1Wqk26PCuaFgMVhfkJ6rUhAyf7pMYa4Dea1Ap+auSoDL0G+S2dXWYtlNAEg0
	 LN7WyZyRO4F3Ej09mKYw4picFbdejxCVwdTc1CAzbwdby6rHHP+btbuG3EMaZgDduBJRN
	 Lhqesvi9guQipd2/HQrlOeQsa+obn1/jREt9GxnW371128rCl0XJtFPtqiEy3kRDoC+5p
	 ouVPUpfgAa2kYGegL+HESWVNXJDMAICfptAtEmlJz08guarWGXJ/co49hI4cIcVUohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWP9je6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B98cnDM9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90D9606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GWP9je6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B98cnDM9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3eu8E2323536
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:52:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=; b=GWP9je6ONP9sPp0b
	Hwu0jTn9L29Jc9UjdB8R/8ydWVSfS6plaXOmX7E4cuenVBU1Nk9DvIieCjh575xw
	OQJKDnZUDYQYSpwgsxe29qjNYIrovcjV4GL5G6kBJb6LEBqoazRWclp7Ib4atvrt
	Cs2Yywj4cwHSk8X2cu/2CzHHofc8BVpUzhR7jvXlxLsY55hKGYW5jNs6MBwNngbZ
	s3hM+2ffdbU0mmQf6RJryHil04SXLyJg+8j4PHOgxlsm3E/tzRzV7Nq84Y7gqlnW
	jf6+H0X9lXEHT+oXWaDtC5tY26eGJ23HGwyeY5u1hOpgBuyzwk0PGxXKmzWfJu2x
	1x7IWQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrmjbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:52:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4016742a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797227543; x=1797832343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
        b=B98cnDM9psROdpOYmw4QLuTkzGBFcy1FcwDZyVktyeNyH/FhJC9vkQCQRkvebxzyby
         eCszuTC76xL5eSBklONYGnYyNEdRaGOuMJFh9iHoP/n610Ukr7cZzFrfO6EEMgzWGrK5
         HBtAie0a51G+HAEqVnVC4UhrcRC94P6832jnqtBNgpqo62m2XIiafX/PXxbFLRf5jb69
         RaFB+S0U56Il9VuRv3tHtzPsM/ByXDXnPtqDOgH7HfyyF19gCv1YO9fWEMNbNIE+uhYg
         S4Sbt5QW0/Tn4jh7f9ZG2AuHRHx9WwRNqwSSIdaeofgb69dC1kxsSoLD+gCZDxa7zizV
         ys0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227543; x=1797832343;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GjIBxlB1Q4QxfKm1SFiOsQaKffpqP0NM6YDPCizSus=;
        b=xHGuzukplczspb83OxLHMseoDqv8aySLh1hLXYgncJ8YFnSgorJVIYd6l2A/jp5hNy
         29xhVSU5WI9UDnsPoKA3R7b9mhG2h2Ut+UaMv9iBSvmzyCXlbDHMJXyvscHz7P9Mgxf6
         FSj5RAGHogl/sTjCTygeGet6f0mSJH+hrcvxoidmBcBD/Awq7cTjfhhjmJzhoKHtIJFO
         l9qmXkfdQbJdGTJVMuas4ZnylWuojm3HS6dRL/6Nf0ROQAN84m86ijDzcvuzhFcPB/ni
         bnE9dZhUzbe0EnSQk/JL2UpipkqYOkCcHlq8yzuCrGribr3cugJJ5qSc3jdrmAumAFrp
         B7KQ==
X-Forwarded-Encrypted: i=1; AL+hErFTTEwYy8mnFRFyMfZqADrWjSIDByvvDKiOKcz+sWz2mlrZS5IR4d7HRwj/jC6GtFmxBaPhn6TbBmTjzhSQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG0+dtihB0Mf0o5SgsAY6uWCZREHPDNiP3OaXEfZR2W9Ahu816s
	cWj0rx16Z2DagUlMU7VpjoCRO6Zs5Oj0X5KtKYtL4F2mFT7Aj3YI8UsYIf3QS8URwleXTR1MUiM
	wRfr7ebyXvX3kWybbTLUEmz5WNMtN5hRpTL64XvlC9cpzFOx6xiFJZjPzAQKaeMplOusX
X-Gm-Gg: AZFdTZeA4NKYhme+ZZtUFd/cS1dxucVZmie6z7CxB57gFJlY4rFRe4U+4zGk6rFAH6O
	VNKdHJblhZuqHEzbvrM7D7d1mkHIvP5t3QVL61ZmHAx5mzwrUo2NPjhXzRrTaNp7GUNX9qKV2XU
	KJAF16x4dzoV4IzrO5cb938db/x89wnlDOiobQp/nlWKGnxnxlxyPNtTNsid6dsOOuVYkMpcwiS
	f+U0Eh8FOMqVepYY2xLg8NcexW87XKBpvwgYW0lZSEAeW7bRdabSV4BSqLzBDh+iAmXsNLYGpOI
	kGdWAJRE8W2AN5mAMcheZ910tlfkpi9A56G1WM/DUGnYCS3pV5huel2KJChn4dilapnvyMhLy8E
	YoFzaYojP0XUaQnxZXZDxxMo3S1B0QbLnfjsYHOqf7lDx8eOJE+smN+/ld7x5yYNllm5icNlhpp
	I8Q8VVj7t39CK4Qg==
X-Received: by 2002:a17:90b:2dc5:b0:3b8:4bca:bb1f with SMTP id 98e67ed59e1d1-3b8e0717dbdmr4707939a91.67.1797227543120;
        Sun, 13 Dec 2026 21:52:23 -0800 (PST)
X-Received: by 2002:a17:90b:2dc5:b0:3b8:4bca:bb1f with SMTP id 98e67ed59e1d1-3b8e0717dbdmr4707913a91.67.1797227542681;
        Sun, 13 Dec 2026 21:52:22 -0800 (PST)
Received: from [10.92.162.102] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm15027977a91.3.2026.12.13.21.52.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:52:22 -0800 (PST)
Message-ID: <e03329b4-37a9-43b0-8b44-4cc360491b0e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:22:15 +0530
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
Subject: Re: [PATCH v4 0/2] Shikra: Fix qce configuration
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "David S. Miller"
 <davem@davemloft.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
References: <20261120-shikra_qce_fix-v4-0-5249e31394ce@oss.qualcomm.com>
 <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ae3ce68a-162a-493d-9f08-f2fb49d4d5ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMyBTYWx0ZWRfX86rDng5bU3T0
 CAy/NLH6K6TIp+vkNu+ugEy75cqbVJFKzRlslk3y0ZUa2nVH4txAFY1HVpjvi8W3ADYNL96D/mD
 O/Ttvx9W8LlSa5z7xF/H2ROS0zxhs00Ot2U6s8nUWqiROiODVN+L9/RdRKMx7+V/vWEdRCzCplh
 3GMrUg2VNhP96patEZufsWPVfNUGir0FBjNhy19h4jZamFStwTISM9WhqRrCCj00tGMekmtZCmI
 fIZ3TzcsGNow4SQbqakZ57Eru5HtkmPxp7olsu9Q5NpucoNlYp+p7bqLjnIzYd9A+/mrVWAvCPM
 P3IRyDPlcfVmSgfqUc7u6Z6C4T1KQc6xoNlonI8slVeQxjt9ap716pRWkmQGxCpqn81KGhvrV7u
 j5YLEMQRJjIR3skk8SWuuEiMtynMIn/H+9iR8+DOAgYXMOdktputOBESbCrfT+KpQ4Vu+R2w9A0
 ZRaPmvUn07cVpOkfD7w==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f8418 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=DpEX4kbBojN0pX7LdfEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: c_zqW9lTqe8V4x1Ur5j-yzKhAe8UGObU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMyBTYWx0ZWRfX6Y/oK4kXvWgn
 umaN4R3AVxnVZ17BoDYVSIN35w+St5hLouu4w65zZppk+zelZpPSYAvMHb1j3oS09hoPbPTt/IP
 puZpyQgQloHPbAauycdlN7JqA8q/8LU=
X-Proofpoint-ORIG-GUID: c_zqW9lTqe8V4x1Ur5j-yzKhAe8UGObU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140023

On 01-12-2026 10:52, Kuldeep Singh wrote:
> On 20-11-2026 16:59, Kuldeep Singh wrote:
>> Herbert/Bjorn,
>> This patch series fixes QCE on Shikra and targetted for v7.4.
>> Shikra crypto qce binding was consumed in v7.3 but DTS node got merged
>> in v7.4-rc1. It's important to merge this fix in v7.4 to avoid breaking
>> backward compatibility.
>> This series updates shikra fallback compatible and hence, both patches
>> should go from same tree to pass make dtbs_check otherwise patches from
>> individual tree will break dtbs_check checker. If dtbs_checker is not
>> blocker, then patches can go from individual tree.
>>
>> Bjorn, will you be able to pick both?
> 
> Hi Bjorn,
> 
> Can you please help in picking dt-binding and DT change through your
> tree as there's dependency and both are R-b too.
> Picking just binding change is making dtbs checker fail[1].
> 
> [1]
> https://lore.kernel.org/oe-kbuild-all/202409291949.Ryb99sXg-lkp@intel.com/
> 

Bjorn, this was initially intended for v7.4-fixes but seems cannot make
it now.
Can you please help in picking the series for v7.5-fixes?

Please let me know if need to resend based on latest linux-next tip.

-- 
Regards
Kuldeep

