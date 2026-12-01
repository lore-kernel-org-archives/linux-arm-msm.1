Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140459;
	b=43ROdzpITUdY4heAG5HFSsCV7qmFJTMlgr6X6uhX4HGfuLUghh0d1JLxYqT2Yo2c8ycI
	 gwAv/jKLH+inSQVyKfQ++K4Ut268dRmtQGy+WaCoZ/ytK2ePRkd7fWmPztHxvITOIxdbE
	 8ER1RpWzJWmRn65p3VSJOq1EadorUJV58S+U2m55A7q5VqE2jV8bkVM2SocDUnBWya+LN
	 nAdWB7PjxUCLtkkR+bOmLjxp8o4Igw6T4wYId3SPfKHHmQJnBUakBiya5h1r8cJeuUuTj
	 b6NvD3CEMdka/vgmVBODEBIqWdsCvTeeirKCE9Yk6YSEM7SIg08UVAqi16xzVoQ4Afw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
	b=0hsNMnH0CGAr2AtHJUVdKfNhiiqvAibdsSlIEQ/Uud4iYs5hxLQ+PitW87doQSzgChbN
	 Msdj/d50viE7kjMtri2UxCXeWlEBcHR5jtO2vFSfqI9ohHtGIGlJCAGGsqxz6KLfahoNQ
	 qyfTSdHqVcLQz5FgN81uO33DHAthIB3xXviTMK/792eT7CZAgson94GDsfyTTSmWODWnj
	 6MbRRAy1lc2P/xtcShXi7HLFKufXsKo2UzWbkWya/CDnx2tRK29B8RG7dBc7SjrU8f1YM
	 kxXlYXfyfLJUoZE6djHqqUa4Uztb3ENz6gISJlr5IXZ4F7Jr8Ik6tyAorPlNtgGVOYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ea+hMmwb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4uLiDI9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61522606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61522606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ea+hMmwb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P4uLiDI9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6tlf1079620
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:54:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=; b=Ea+hMmwbLIaSfPkB
	zhhrBsnyV6O7SYrxTiZHIUHX0sm3e7dWBQZBsZgLAfKpSpMCKY5ZLwaq0LHgrsHt
	OZdcRcqiTIbgp1JQyHp8tFgsT8pfnIVMIiZBDKbC8X864f0MLKsUGIIqRzRIyqvW
	Qy5tOTFIe76DRXr7buSCb/fa/RbWW2PVlJ9Ouj/iNnRoxJcxxvScK8yqHhryN53U
	Jrg2HNHJEIXfBRCWckwlFQucM/teicZq9hNy4D7Qb8q1fXiWOtHonpKHthjSiYp6
	BcJ0pOk0uiL681hd2BW7buM96o193vO79DzMbD9XfVZ8TBSGNFTtHvRfDWwlhqEi
	t1WwOw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2mbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:54:18 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so480888e0c.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140457; x=1796745257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
        b=P4uLiDI9O+sos0S0URyew3OlDhZa76cV2HT0Lww9FziSAnVkKkNajHfMcq8YqT6ids
         AKMklCyJhu5zk3UYSRt0lKNb3dawMN4K6orbL/nnKNXj3kSkja1WX42Nutyxuw231fE5
         UhL+6dAMyRURERswB6ZtfhEdWcJ5YhOn5hoT1JhfQHXcO6lHtdZgfIG6Ph6ZcY6ohXjX
         J9AJ/LDDbwC58FniYEB9jtDoSkSIiphdd77qJAbb/aGSw/HaZTgn/9l1l7puWZqZb+Im
         MbxylfhBvn4fXuoTxcuuK7TZ3BtjLkWYaZgEgDhGS3VPJ+eov0MgbagCxsbxUsbuGnpk
         v3pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140457; x=1796745257;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=guBXMkepbHfwPo6St2BPQpXd9MlcITecRMtWA7k9GZk=;
        b=FaSEvk6Y7cIz08Q4qzDTY6Pl+kpoLZiXlNBb8DAzb4tBHjB9uA5/yJUQcRRCEJLUPv
         ULNMA/bGH28olV5ezf6DhEIetHEi79q13CSNSglV9F3EhlgswR+Wbv4R8zb/E0SXzVLK
         jZNfOSkeSmUvq+wm1Wgjwc7C7VhFGEefBqzQ5nB+xQp4XLsf0L942IDhrN9aPCOkz7Bf
         +NvPPnYHV4wBMqz4QLbDgWoisz92EwasLTrVoTrnQZcj4BnmN6Ny16j1Cx+JFXgHdgsH
         1PyzWCfyJ/aWn/aiHyb+79iun8PWQKRQMmQAO8/ZoR/5FFfjWOvkmyQrXKryu6VyknAC
         iZiw==
X-Gm-Message-State: APuU4Z/NlYJQvFXrlgR2SGhrFI/UPVaqYzE9+RtFiYnKVrzPRY0zfbpE
	S1hDxjopLtOeDmciejUI5/Ia6m+7Q6uI/jCy1p7ZEJVZDDjacvDIYzt9qpuiNWqt629d+L9FCPU
	+uRWiu7fEr11bVChtsOnHjqd8gkFZpaSQ3hUoGmxziy+94Vdvhwg+NJH7OnIhTINYdX/1
X-Gm-Gg: AZFdTZcj0OgFISdUNZH45yZufAjYaljshjxkee5hW5WXUFTR3Bq2fGbQB8YdJOv5D+T
	j9CfCAjHWezdx6rez4JySs5tzcp8+A6tX18A6mjooJbK1YdWcJDaqc4G6bO2nMBWSod9jF8NrL/
	onZt+pZKrRKt+1gHw4HVkTB4KVU7Hx/pHpnmU5CvIWlOVx1PaEQjoPHsl2ivuQjW00bnd0uvlPE
	Q/q21J9li4hQS4qQKkboCAwv2A3FSNeKMYWNUIJz9tKOYQvcThxD6w9RknfPnPkiqC8OKlLhbOO
	8/nrIyC6dcJq9JA68mWBwU9g9Epbly0pt6f/+FPOoUSzPCZUdnnjN6nBY77Eqt5xSfFuNRoNVS9
	kAO+0cuGObZL+D4O3tOqllwFIlDdsRhNsiRApLrsdtGcoL4BuKnCXlN/BMgDf4eiuvjU9Uw==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29834127e0c.3.1796140457460;
        Tue, 01 Dec 2026 07:54:17 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29834055e0c.3.1796140456901;
        Tue, 01 Dec 2026 07:54:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc02a36522sm2044990a12.12.2026.12.01.07.54.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:54:15 -0800 (PST)
Message-ID: <92ded902-51c4-4ee8-8157-daa67793a8e2@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:54:13 +0100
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
Subject: Re: [PATCH 6/7] dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the
 pins pattern range
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-6-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0KLmPVApj0-QulXRyrzvRSc3cwZWrzjr
X-Proofpoint-GUID: 0KLmPVApj0-QulXRyrzvRSc3cwZWrzjr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXyzFq4fn+yI89
 UrVWtC6l697MRA3qgBIpZ6JQfj4kDmdpb6e3WLgwcFpNBnYrRedbSPId5PZPrVlrBMBE1Ru1Pcf
 wFPB9nsVhlpOIBhveNrgVvitmc35/C4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX94CWgzWy6m+s
 1SoPUgzpbPNgI9KzZreHaGRZvOeeTTy8F9rZPnxrL8eIxgg93uqqmHgj5LAuF8DNOBZp7HWoAy1
 q2vxZfMGv9rAoSyczCvolP94jCEeCET4j4U7Oh7bxv+fY4ckw35Tx0FEVoiXLVRZrPNWqPCvyez
 EmK6y/TcyfyJbYauXBONX5/iOvCC30lZHQb95uIk0XoTcsF8O/EYJD+hCIdEPNOEhe2wO/hSqfO
 7L/Tken/lICSCjCphWnlwe9bcObCQ2+650C2LHoz86nLuAa7RVIZQUN196vR1iuZQWExSrsWDc8
 8PkyVl0WOqkKosJCvTc1Ok2eAI6KinGowdRLWmV3OR1rVvv3s7gfQrnbNRSdEp3su1Hjc41+3vc
 TomHb21mZGFsG/vx+6dkewH3hmFCVIA+K0dfa84q766mgNUG0o1PDWPXvXeHt1z3B75zs49CMeL
 4AJIjnLgPWF044dbfIw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0eedaa cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Qy--tIpWSD4LXBOp-1cA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The SM8350 LPASS LPI has 15 GPIOs but the pins pattern accepts gpio0 to
> gpio22. Limit the pattern to gpio14.
> 
> Fixes: 2b4e7a87276e ("dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: add SM8350 LPASS TLMM")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
