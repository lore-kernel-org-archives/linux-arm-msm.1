Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916740;
	b=GCS9ayOZIo7V5OyPc7MZ2bMgT6UmcDnSAfP9X4ZAn1R6rGN/72Q0zLvi+9/rLJ+oCAWc
	 SBV3ornynKh4K7h/p+FUk3KRk61NxYFhik45T4LCCk4UizR53O9lNq8pwOVKohZunK8Ii
	 sjaB/Nh6p+lF3iMHag+dZZ4Vh03Ea/pAN4FEvUp1MVVF8Bn10hyJ3zo5KoeMYUHmlbNZx
	 +3+AoXndo48GSXqw+xhhcM7YouOHkxQ0JpfCnE1zgCIXbeXlaYHfeS6HUvhedQTE68fwc
	 uLfcf9boe1wzCxd1h7paORW0XOLNBK5ElyKgu1LCtgR2bMAFinHkiUo9/HtaAYHz1aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
	b=nhGqk/tmf4XGrnD2HXDWo2oZxuIDUchednL5Dm8s42vKmA2KDxCtO4HcsFEu+Cyx7Qcd
	 cnxesd/rEUF2/0ZYC6CM2aaxk3GsF3mRFuw8mgvtlLjRlDCLcXloxWMKQuFMoiDvEGUgG
	 a7dvpEpLL5BohmhTEuVDx8so3qO7nsIk+kAtXrPLiqTVuAVsBkDWDwLMPwUPdHY1x9vY9
	 4WLJX4lZhDePsv1pTDoBCarBbK0Izw3QHa0g6EqkEfapFVSBswvKIlP1T22ybmNoI+brZ
	 Ut2I/vTnUQrGI0uJ/MjhYL4uzL3bFhBXtaRzDdHkzSOlsscgOVoS7fYpKMhy7vS+FLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LowaEuSH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxTSCkCh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAAF606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAAF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LowaEuSH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxTSCkCh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD4ht4097729
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=; b=LowaEuSHgCiz8YkA
	vQ0Terp3erWAGqAQ2S8t4EJzTy+h3/RtJNUFS+VTwbzJT2oVH7EDjiMuG2Tez+CV
	1fei0bst0mPO5cI0TzVm07oMLvmJZnoz+CkAu5zLG+EHqiw9fyJwFKDNIF6PvA10
	8mW0qVjwzUbkosJZNMdfHq736zmvRItudyltDDK1yJLjBxv7/h9nxTVFK0jn1yPb
	7JpKIjblIoNU2HlyZ/M1wngq+pgrn8KJPYz9cuELsfk4xfG+hDW4JisY0j6z7/lC
	CRKHbpHr0AZYIvkO0GYOMM+UQABxf2xn3bch4k30QKHwga8ET3GlC4ePUsjZBhQN
	CbEY7Q==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghwwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:32:18 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4485c1944e8so90176fac.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916737; x=1797521537; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
        b=WxTSCkCha6OJj+mZEHnlIeydL965ITXuskcyJk0qgTOAmClIYw9J8u3tyo9cJMykfJ
         i9vdCzLrmR2stuFq3etV44oV8xaM6kYYjLdkzwoj/bMXALKb+8NXfRCyMcJR653UJzrz
         h+m3oWZwhGUhol8fSCw7THFbjoRVpoQA9x+nv52ZtBSVelM9BdYu9lBOC5sZFJDNFbZX
         i5Yjfv6rjsBJh0WmssaLsJvsjcHwyKtKT/iOIIjslzkwsqmTrN/DNbp5TMgT+Ij1OPhQ
         8gXD3a9KCjFyieaz1CqxoPclBO/vLFciS4ERXgiGC+rwyLq5lJdnG/WSzTmx7jNdbJth
         rCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916737; x=1797521537;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ2OZFRNUf3IKokDXB+GXxZoulT3dCc5hOY1m+4S2ZA=;
        b=FwjwczraZz7MmtfNs2JP1xSsXzn82ySi9bsRsJo3VZXnyuj31ZsiimrkEt2/cdYfpv
         sNmMOJ137OVaW4V63GoR/465cVlu+bhL6LooSgJTDTaPqGaAKRgo6RToS6+h2ahu+cSZ
         ZNAhm39LiT/Xv6ZMgLkx0VGT2rYAzWujgH+7/5GziIFT5Ui278rZqUZ1on3kaS2xxjw2
         oVtGjpwPoR6vC69YGtDHg8OS7qBo01AlO8v912OxVmf68SGZmOegzZuNP9wYMuHTa/1h
         Lmw4FNyFNUa3fIRuVvH9HS1jANKj7Y5hqTnTUcHVha4J6JLk1/A2cUDCz2azlgVxGoXr
         JtEQ==
X-Gm-Message-State: APuU4Z+oA8E26+JCE1GLYIH8gAfYMaYYHO0HHNxr8xx2jJJHPlb1ezUp
	WIy8ZxWmIQrbPEoG9RJECyzKgbkjZwZnw1CKIEHXMLYuFEtz1rM7fHbbk3jXLS6V03qDsB3ccej
	w5KUhjW1ILCyZ9bPKnb6Aa19wH+3uDgAtYBXZOIypuj8+MXULpJbph3y4pndzVab5zzIx
X-Gm-Gg: AZFdTZdzYBdXVXSf3tBFnNrdjYiM24+SHoaW0LZcIzASUYFpbxHYrHZRvVh/IORagy4
	FvwhqsTqPk2YF0NAS0jgE47Z5XJAwgg3h6KEajDzdQOLcrMoJFSC9Wy6wDUJVyF70YK8JVo/n+o
	5Ni6pj8/tzV+y0VPxXEb7wXYo/hSpJvM1MCjmUxNzfaBCOjl9JOL7gjfTTrnXWp/JpvVzZAw77c
	REAVcFRJ6a1YgoCqaIQgT6+B8GBB4EwQnx3Vx/971HSNCtGQnlolYzg3zsb5Mxr0w8tp17dS9Y/
	EB/StlgzPaqJnpZ1Z93LZFwZ3vUgtwoICXrt76FIDwoMplhpfYsSyv1iLEQQCCcpjrIiW4MA75k
	p8oYJ7AUEdu0dcfgErFs72dRkJwG0RdVQ6ebpYNcgT5kTDTZsKEstdApNpGqVAsw5r2cWKuU=
X-Received: by 2002:a05:6808:6711:b0:4f4:d7:b168 with SMTP id 5614622812f47-57f9e29bbb7mr6793590b6e.3.1796916736793;
        Thu, 10 Dec 2026 07:32:16 -0800 (PST)
X-Received: by 2002:a05:6808:6711:b0:4f4:d7:b168 with SMTP id 5614622812f47-57f9e29bbb7mr6793526b6e.3.1796916736267;
        Thu, 10 Dec 2026 07:32:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7b55bsm204631666b.66.2026.12.10.07.32.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:32:15 -0800 (PST)
Message-ID: <93ac4fe2-cd66-4c68-8c2a-a836d1ded616@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:12 +0100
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
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CzEJ_4c1IUKUtha0jZCMO23khCyXpluK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3Ze8+UfoOYGo
 5Ucp4+YN+w1QyHqT1Sq9GEBRCWJw982fMHwFygGkrdL2szApXu0TQZw6fkjLBzhkXysi9oVjytX
 ZQzOBsSpijoKopOyQ9f6N/nyesB/t5/JgBGfWT6yQ6uHFjw8mXk79j1y8fn+bb97GtjCjrJqjlg
 37ASvRwgEpu3ge38ahjabnY+jwLu75sKYBWSyvjs8SXPSVJ5Cf6Jfp5rPPoCUMsT0JxUI8aeJqc
 T8kuhpQcwT7CWFptZTmNMCGFJVDtXgV2EdRHdC2RduCBpzvOd8Lrxx+Sy5CjVbrRUoWXcNn+LCq
 dVK8E1hmCOJu01U0k46tMuxYc7JmacnEWz7PxtQUVDwF2oMRS/+lWHAzjhObdZ7rzWG/GhY40Yj
 6tSr7KtOH3Xz7MAaPkPpezkb0fOAo4vckW/GRub+GqbeKxz5TzWW9+j3fqRWnjBVChFVupQ9Vk2
 8+s+cUJc2D1lpkrNeaA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwKF91KroQ2ZK
 kI83bZTGhwsXROxod7HlAleOpOLkC0pu4RFxJ6HEf/61hM8GjsHNLSEzrK4vO9DZKvrUoEz+GNW
 /Pk0hJ24OAKbZqIzdEmJDEg2Du2CAyQ=
X-Proofpoint-GUID: CzEJ_4c1IUKUtha0jZCMO23khCyXpluK
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac602 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=tjjZncoPaqEnDxSCm50A:9 a=QEXdDO2ut3YA:10
 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +&remoteproc_adsp {
> +	memory-region = <&adsp_mem>;
> +};

You don't need to rewrite this if you rewrite the node, the
phandles resolve anyway

Konrad
