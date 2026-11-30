Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033781;
	b=q2DVTY8FU+vz4dqjWNwxN/J0urXFy8Vulo30aOWfha+Ne3zjZ4axtuDgo2iKy/IyiZWT
	 Uxft/9UPHAt40g0S2XPDbIE+7rqbSuSBa9DGfzT+Ecrj5UQMpp2zE9iclZdNPb7jd3qa7
	 Ye1yDL3s44z03txHn6lj1uCNsX0+IpCYUsMum60Ddnpk0Xs7rURou6O1+cJz1M6jaWEhc
	 IQMnkPYJLIiP0553KvasqTBs07vQXS1TkTHWatt728TwG8jcgOocEzJLFM9DxQ9TvAsIQ
	 KCLuZsNX0yt8HNRTar4lJZ5NehutWPWnTRzJiSyVUpAftoOmUcG2Jjv4/FJtVuYv2bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
	b=pdMbHYYGK5j/9rs8AX4J94Vc31lXz1fGaEfLA9IDjHxtgS/2bEwNjElFkQ03vjWxNZ0N
	 mHFYRcVZznIeqmzZVMHgkfEgntfk2fiULVmRNnyGI6ns+JI1iQj7MWjgD7eI3W7EPDo2w
	 b+NzGuctxSip4QcG/Cl2q0i18CbvSlkf7xLQkPq5eFGN0sOzRLpaOLNE2ZjxdMu+M8JE/
	 NjMxdVHjytlh+TfqsQ2vaTUc5mBL2OlwJnX8Wm4JzXz3KjuK9csSwxEDh8KHmXL4vaG3S
	 Zn9MniLDoq5HokNsNylPDGFuyvuGe2CREyDSe/Fuu6yBOO1wllOyVlzcWSQpSqr2BOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C61606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C61606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfN33935069
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=; b=NVnJ+ht64oxuWj8o
	kN4eLgW4VrYazfQu9/k1ow1rWswBXgd6ItVAPMWjeqjO7FcNgjEPPwbH//+gVMq6
	3kEjc2h4E7S0J4r07a3NCBN4V+HSfe3NkuxMGGm+jMNC6A1r4dIs1G5OQy9mfL9G
	0vTNXOg9QwxjTLWWAJfXaHcooH8u1lR+2SNzQ1TIsuwvPpORzCN/HCEsfABjopCp
	6T62Tsywh9Dx5yBniykR4GhoOP9jU5CUREC2RgQjZeC4DnZ4rzI9igVwW72AvYrP
	HJDC+C6EMpSrX55KMEaszdOQtl/5m6OgNhBAvok8+jFSL2ss++5O3ytZ84flEXx8
	k6VOvg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj9jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so1180150685a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033779; x=1796638579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=a2+M1VTq5npn90jO8+d6lmhLKIbEqoRzEjeeuU0ipLYJpqjwFUQxoXT+CWfkSwRm1L
         jk5kOUmAN/NF7nCw6MiSHZJTfTT1Jb2j+G9YZm9rJ35eb5KaGkOXrQa3DdA5UaGKpcpN
         fSqUSr7WeqfNJBocpB7hsdta6SplYnObF2IRcKvim7iIDR+xQ612dH02mZ3aoNLluFox
         hTABGd7do+oT8OMJTCfyXJdz/08gksUpp9AdIIGcZkke/Wl7C6KGg+6c2akxnsYk3ew2
         VcjsAIa0DznBjkG5p/OmhKAs4EG223G/VQcHGcl/CAnVotVuJgutOSLx0BJQLVPk/MTL
         Yecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033779; x=1796638579;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=zn53IUylrpeMrqJ+x6hmZEPXRKc9j/jm4FhQA7dt+CfCBn36e8dsX+pLY/WqHgx6w4
         C85N41/4UVf41BF4e5oRHKjrzfoMN375wve7mGWMaXKj5a93TH6bBhD80RwUmU4XyjSg
         QhsgV8JrMkYO7y3HCznWAA5CId6YsytN6p+pIBfSuKmXRWqXDaA6aWi/BhGa6eqI/Vbt
         MGZAAFIhgEQnl//GM/y/99HGUTL+ujOqD9H6C2HlnkpDqBJuEMGTE3Ot32ABkBbdUciq
         PAE4M5NSL24HsukuBk0AZHCY6dN9H0suS3W78P9Tj33kKD1CyGRvEcYZoFVgzZaUREdA
         k25A==
X-Forwarded-Encrypted: i=1; AL+hErGnxne7Ek1M9QGuz8svrEYGBSRfyMyT4Zk3wtauyqDZkf3nyvCoxYRLnTXO49sihjzHksKtfqJe1KOEXI9c@vger.kernel.org
X-Gm-Message-State: APuU4Z/aWDRLFvoIukbdZxzQG4K1tR1V2SpLEzq0SrIFoZSZa7VIg4P2
	MvCDOjCxMW9KG4nmPrLVWK9YOWOj4dE/O/olXCkVmgYXaIYzVxQ/Vmc8jGxZycxU11kwV13moyh
	zUF4GC6x8LMXi9RE/7rDSGF2o8JrzFMM+ZX+TxUY2VKivcEOWVmIzg90uBxskbF/Eu9/r
X-Gm-Gg: AZFdTZcfMrAoadqEiaZmUSHWyHjUIndYvd3Pjcix4Wchb4UYeYVnCm4a4wyk3oioNpl
	3e5yYRsdh6AQ457s4sWYHZz7yASeGwaI+gEBcb+uxQNBmP6s9RitAU/YKIKsYgoG3VDx8aqR7+X
	tOr/fUUK40BtZby5GNc58tNZcuIYvCjOu9YVBCs3ujtBolaNcktEdc/RjujkuMk4JEEJnJ4wvwO
	UJt30gf+KuIY4YuqnXOXV6g9wnPXMEIewFUVYqm9dIRO0hDAH5nfngE8gt/+Q5d9ySoZJPZco4c
	fEBc9mEk7S3FcEAdi2hQIpGYosUu1Ut5Un62T7uDK3HAKqi1up1kk99hWC1q0ajphasW+7PJjmK
	vLNCz7W6krheiwGNR8llgD6Lz+URhuun/jcV4CucK68DOok4iR2JzGfy9V7YvkBqubpr4KB8WyU
	UV9tKNX3Uw0oPZdeHnj+X0cujtz+ny8QxxZJ9IwiHN+W+F1lqDnWJdnLVV6zvC+g==
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983338485a.52.1796033778894;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983335785a.52.1796033778427;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm60976386f8f.26.2026.11.30.02.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: halliday: Add the gp_mn and gp_pdm functions
Date: Mon, 30 Nov 2026 11:16:15 +0100
Message-ID: <179603377333.18262.11337619133029970073.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
References: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX73GsPcBrSccV
 VBd79l0IMx7OPOuyjzbz6nquzc/qj/K+p+Nd6JNIqagPwRmX8n2Fdc7YMs7w+kFzmzNIndflVU+
 jF6Cz1ucPS3NBsDbHv6yo0H3oFHUpOK8SIpCGIyfN4Bs5oB3zw6kR7ulxvv/WbTfhG13CHCdpqb
 r41vyUIHck5Q+iLQf2jg41RGSgKwq4vtSTR8dzfhjiTdfFmJ4aB5iNE2/idRfhPSnzJdFzeggzb
 8uKxWl00etPGYQzgXdXG/UKmDW3kaGgBi65WwcxvyB68VECNhUryH/7WHfeUXEZLdpHAbNgGVlr
 nuTDNnKdrtEZ28a3zjBIxSdj/GUHDdzRNIF/k6+E+RGBvAOwjJrTTfwtY3XDMMEQ1+ybojTij7G
 daxSjp0B364jS4DXvXj7MYFwWF2KvWSTOX73zURATdr7s8y9C3mcqoGmJs90/PMxAm82rBLMLWE
 3RzeaRxgtIHvBkfwJkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfXybMMe0zz07EQ
 d6b8adzqS/oOSTJxsBstkIbdepcIfny/VwBonstKz6N2treSH2Xr5WDiBg3dKLRrdRSb6Hd5AbJ
 gKVKZXQ7lXxJ0U6LtheqtKwISjyYAZE=
X-Proofpoint-ORIG-GUID: VDVFKsKM8EVRcVMFuUfQQvAPeWSyF60E
X-Proofpoint-GUID: VDVFKsKM8EVRcVMFuUfQQvAPeWSyF60E
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4cf3 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XrskGSP87xW83rHnwWQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 15:22:31 +0000, Stanislav Aleksandrov wrote:
> Konrad Dybcio pointed out three pin functions that are missing in the
> Halliday TLMM driver [1]: gp_mn, gp_pdm_mira and gp_pdm_mirb. This
> follow-up to the applied series adds them to the binding and to the
> driver.
> 
> Qualcomm's downstream driver does not have these functions and the
> Galaxy XR does not use them, so they are only build-tested.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: halliday: add gp_mn and gp_pdm functions
      https://git.kernel.org/brgl/c/54054c33e52ac186659fee0167e79010b2540aca
[2/2] pinctrl: qcom: halliday: Add gp_mn and gp_pdm mux functions
      https://git.kernel.org/brgl/c/8646b65fadc110a6b7ed7d07de5f2df76ffa2c2d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
