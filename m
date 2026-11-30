Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029217;
	b=cXU8UhsUjXeSK2o4wkv0H6H6jxMrA6MMd/VbgA8zvSWVG8Fch+29N212UPVzm9dOTBAX
	 HO61mhZhXz9fy0ln9EisdcGuIXj2FtmqNI1Ds2TBFCXYKMPNpz71DJFg+B+5ia19KVa47
	 W2Z9LkFoFQt71pqzeLf06cI+f34z2KysHuOIdg7xrvwffIIBd93dDoJmKTj0kYm/Wb+WS
	 tm7v85lqyLvNTgYiO4cHhKW7DNXAslYvHgfU7QIBnAby63V0KgsY0vsiANy8notBWdbD8
	 3myOlVdaSjsl2DxfoRXo9lrEXTXylNcJMckT+clcVSD3uydkqFAOO4k3pclVvJR4Q7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
	b=zupXnQ5E7IFdegdo6UW48TGkxFj/Z9N93yKpBs1rqOHYoz5GmJPlewEXXviR1fzDcn9l
	 Fhyq8d8AjoBGA+Bdq2Vg5m+0gZrxDHkev3m6oJmFXAEOS9HRS9k9Vy6hkpJ+CYkVt5zyb
	 cvaexOgTj01Qc4gFSkBo/KwflKg5TjvJuTY+v8pNTmmISVeFG7ug8kh1qwlmFtwamUMaE
	 xgB2uTyFNBf7V/7Wr0K+EDuIevjJjcx8z3jd9v13hVbhDLu7/5RPpvcMjbRnQuo/Ns1RC
	 wYkI+CTPpojVA7pPR3qzy5SWQodWVfDebo2yXt16KfJPYLqN9/QXAxnb0G5V3iGhekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF259606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF259606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n3YB1639116
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:00:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=; b=GLha3CcOA3CErCKn
	0bmE+2/7VBkb5Q0yi6LGsog0hhtvtQqd/n9FWGyl6MBzL8dy7RVBObTsxlhC8qye
	WaAtQjnUu7MJHYXsf4b0lgz5sptEudwmOtWAwfhKzuiWoVUdRXj5XK9fTsRCtwQ6
	A8vJdaBUXtrzFmF4K2Rfvjt3qOYF7RobuYUVbyyxVk4KfHxkjxb5WqYPvnA0/1j7
	PzL8diItcaecpkkW9m0+A6aqFCabUnz9PKoCzPw0N/rn84gfHhjpFEHnguemetft
	3eTN6wavqn1+XkpeGUxZbb0AvFyehBlKwZd4PGfVJhkSlLDE6TkqyDNuMuN3wZ1G
	OgheWw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477ggdm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:00:15 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921288e18b9so18507336d6.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029215; x=1796634015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=OFuzJbSKkaH4qpQT0bbxkWtl2SyoFxqSRoHZfsGI1ikdvm0ttStEoj6K/mgeIgax+h
         BC74G5keJhRa89pH5NkgHIkLA9arIMP9SAr9IJXz0tfJYBZCSMHCIga7iawCmwEr2tVz
         kGeQtqnML2kBzi2n6CI8FIznI1tn83mZ2T1ICtNyN82nYXTr0TrDBNzXO/gPHTLNTiy8
         i2ubDYVgNlcwUyCBWKM4pmBNJV9qjX/zNU92gfNgFjHTabpKKBPTFfvecForw1XiKbgP
         KwnvXCawo0QA9KiqfYtDVBYy9sezzUWLnbihfRyJr85X4uag9MjJomw10YVf8xU4DNp2
         dONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029215; x=1796634015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=yhS6rW47UxqDYg7uzNxCa4AO84gS+nh+SwoiVW+s1s5VYeObOiopJQltSxwK5dZzIn
         pLknA8TFtDKihPam8B68/8Q3PhbaAtXnq70lFMPgwI8j670ANN9LBPBnG2bBaUOYrhJP
         66KVthtJjoMfD9UaA3vWoKUZUDc824NyROMBjhUNSbWKsmsCUcY5pfrBkUtVSflqF0Qi
         s0jZh3QE3GIhjQPAOgwzm4PdlEEhGqb+ANRQ5UBOWhZMKl+rMN0exk7OQBepn7e19QR1
         QRIH/4mMdLiUEFssgXdhuVVPbniHilOtPK+XVsCLKQ4sIgTbZbomwyoVbYjszf1KLEpE
         kgKQ==
X-Gm-Message-State: APuU4Z/rM6sdepVAvbgxMiyvo5mnNMozL1szasbJmDeAB49LmJlxfy5D
	J2/6iWGTFuLZ3f2EjIg20Az2sxroNNHBIBxQy3a1RlE32cbizXqr9H3vOrKXToPZVhiSLCd1DLD
	HS/19DH+SRFI0PbLB2qd7KrwccX8QOsnFk7u8H/fpaQvp3XBqdvyHtRBy6ghDIIW4Cj7m
X-Gm-Gg: AZFdTZdfSN6lW+kqxSQE3XmXGl/QpDEzp/JUFjJO7AoVafiDPRB+fGGBnnVFLH9NIss
	5oXj2mwodfTIMDx48nKPUPl/GaXWgFzVsJAvJ9osFfMVLH2wbKsSVR4e21Yjp57ol0m5NT+3vsG
	nRI7q2yAl6hHgHE9Dg6YZo20pf7U/YNDAhsCEpDuRoXYk6zFEW84KFd+yDFAMsP8T+eX+lNqAge
	cXT3Y1EzUwJJJDySv71YzZKMY5TWmOkAjsXeN2AdWshgMznRB081nN+MSro7vHuLLy+MbKKYWxh
	fCyxCkgvnCxT5gAgbgcqHHJMGaK1pAJBg8RoNW4NwbtMiHqCMjpfSK05mnoFa7rzVDSjkYvsTfg
	vQpVcr2wEmSYIkN/tkfoW/BmS3RvraCSCjbUsYOSt2iUVLwmt+fyqko7w
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049794685a.0.1796029214534;
        Mon, 30 Nov 2026 01:00:14 -0800 (PST)
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049784485a.0.1796029213988;
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8a4sm13950758a12.21.2026.11.30.01.00.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Message-ID: <f4a7758e-463e-487d-bcc5-c0dd8765ee52@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:00:11 +0100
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
Subject: Re: [PATCH v3 2/3] wifi: wcn36xx: Do not enforce interrupt trigger
 type
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
 <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CRr6iVcOiI6BTsy6FBBsA1UY_svdyD4N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX/Lsg6qAq4YxZ
 HS9IXzSQv0x04behIr1uNtTR61qRXs6f3s19UePcbw857zp1sBpDlEjJLtA++g8SLtPKJH5Z2dB
 BuQpZaW+Tk47sNeN0A0nxM1dBLinXuo=
X-Proofpoint-GUID: CRr6iVcOiI6BTsy6FBBsA1UY_svdyD4N
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d3b1f cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Knk3v0qlAAAA:8 a=tb9nwaExClVePTS4VbkA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX5i32wy8AGGon
 As+9e5L5aI0/O3TIURJ+2z9feoDoFw4bX9NI83Xeof5r1ebGZ+OioujiSPjOfK7cSsg/5SSBref
 B5gLCb7MRFKPmx5p6aYuUO//Z8v79zCxUHjnIwXJzycu5yns/+EExv5LicMFgyZJFCJXdL9ufAp
 SWoGK8R0VAUhmKpIKdMlyK/qgH2uo5NE/mOxBOBdL1tIPjVJf3pY2GQVCKWvL0B3ujYlAWhwQA5
 oNk6WJNZQwWmqgt+hCYDUuzC2+5qyEyqVxlaqCg1MNW6UeAHVWrXwq3AdjiJ9bmfvVNNLv11o1m
 SzzRlPN7J0xJPIkUyWHzZD+GmUeSXvdjxPvPrB/jK9zYGSESqAI82zTtydiaa42QASvelSCAJJH
 NchILHTSGMFNP4GUztwLUi7W42J0kKTwBBuvte8u5szR4eUsJFff9avjjryBOgmsufPQVT0wR6U
 Wtn7EbnjhwPzcoLFozg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> request_irq() with IRQF_TRIGGER_HIGH stores level on the IRQ mapping,
> which outlives the driver, so a DT with another type gets "type
> mismatch" and -ENXIO on the next probe. Rely on the DT, as ath10k does.
> Every other in-tree qcom,wcnss-wlan node is level high; msm8974's DT
> fix goes through the qcom tree.

The last sentence has no business being in this commit message
(which persists in git history)

Konrad

