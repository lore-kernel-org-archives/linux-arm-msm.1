Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585014;
	b=WVKwmOLQ/AiibHiwF9SI+rMGxvBE6kAMlwLoeMnQTm8MkqKnhpqbixa8peMhTQdYw+5X
	 7Pn3fxdMg/EGWw8QNe0nneL6VEy5Ay36WNQSjncrTuDD6kH8FUd3zuN+xgge05kPtY5DN
	 N5fsPCODnSinjscj4tWqhQ+U8Y49XnNbuV+WS5mQLHF1SNemAKtOtlmlVRO/rvHbT7GGr
	 wmExHf3rCITG5q9qvnN9C0WemccU5qEXGZXKdlVu6mwAQdU1yzDMszUlcS0/FaHkP0XEN
	 qWw5AnFU6acqwRlgrV8mrf231f+07OzdIrtsXXYpQfxtwpWr9xnjqvBUXZoTUtZcsig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
	b=KUkMDl9mNmTl70oADLFCmwnX5EEbgEC4bgqqirP7RYaWA1jUnkpgy2VHxj0hiEZ6aQ02
	 Bc188IuMYx7vDtCIoDL4BCsh1+1yT/IWR+ayBBZmc1LJTUDR+tF4X/u2t6HO39fG+rtT2
	 2yJjaLakAxjXr4rQnXAXpLrvibSPWkHG9hXAA0ZG0M8AX5tITk1bfqz3bGbyiqyI+O08i
	 906/t4CJx7C0bZH7vdAKcHiIpdz+LGXFB6/KVF0YF/lgDjAI5fy7vgTEvAB65cwYk+rUI
	 jYGVBJxMT0vd6I+ICAv+BRkEfZ6vE++R3/3oWPcVKMLXtkW1BdHBTR07FNFgR4XRZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9kL5L1C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhSF539Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A670606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A670606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J9kL5L1C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhSF539Z
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFhi3126819
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:10:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j83JJbB6ObSTNPoEE3JjMCiD
	XgyXW6zrL+MLvjiTQ78=; b=J9kL5L1C+tToo2fmnsebAnX/CtUCqhOm+3z9uld5
	OY1+sT6QMtXvol2ZKPVnan1MihyBXm3MF2C6IlZJO3PCawfMYq4v87UbBJLkJPhi
	qMX3r66vZTqwiK1oDeFggPLTj8/U9x+1uVJfaBZeo3Y9w4vGdouFEoAmPR8MSBLv
	dAklRgm00KBNVCOYsSA3RabSV5A0xEGNZm49B5YnPTtRE44dQGzWEpJvLcegwN7J
	QV3fdxI/4x+22xPzd+lYUSCa3v+VvmQy69YOxdKwhyszRIhwhpaN7gB2CKT6U6Yi
	K7hXfcQ7DdZKMmBNQRqQloU8ShIgCFYeM92dwv66UM3Lsw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8n5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:10:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cf0da7f56so408940685a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585012; x=1798189812; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
        b=XhSF539ZFvqDCldwlv3QtXQuaVvHAuGjOoMnGSV2MvUbB5ZgaPqpO3ybfOEgBqcsvX
         9cftCoGv9JeIFe6oQNMbpMRGpnkXl38Mj8NfPDqHakGlbKFV5WlPGjjO2H/YDv4ZSdGE
         H+ELUNVCTRgFbKpK/r/RPykDYkJerG/Z52cVFcqlQtTwHOAknCOTBVJRufFhEnSm+lYs
         7lmojYmlIzco35GyItEC57+IDyfVvBvQ3M6Gi7iZWlmCJ5zdsb5bq7ag+xqtqqOAVNwM
         QJLsHvrY472J2MUEvnQ1LdiF2O5eq8PiJ/DqqI0zS+FJ3+0Kig9dn/pzeZQN6NzfybcX
         ogzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585012; x=1798189812;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j83JJbB6ObSTNPoEE3JjMCiDXgyXW6zrL+MLvjiTQ78=;
        b=bnIazpTWUkjVAR+I4YZ3uCUL+rJszAh9n4F4UQJzVXy7UtpFtjReCV4wfgTow1s1Dv
         1WMR1KObO+eQPuJbXhmX566rtBtlF+JsUb9P0czpBpI+J+vd6gueGY89dl7eu/+VTK2H
         j7VOBri6/UdCLjmWmMeqt9enYWiIjxX666xzsi85yLLgbQmghfm9Umg8rYUc4RfXDs1f
         ZINRhpfgGzq4zR6SyLQ/Vrur+fI11mO8kB9iPplozfOz93BtiyVTZIH6xNfYnYREDzgq
         WM2cT7DMlmvSSa3btYGTjr37O+hkubaiWeQheSgN051ECHS8Gl5um6B7QELrxg1RHPTj
         KQCw==
X-Forwarded-Encrypted: i=1; AL+hErEyc8hN43shUgYQ6FgYVUbohtKSNvKyLrh9gISgoBY3C79zbu2ol3mcFJKel5Ent5UJnOZTVQQSMXsLbyiM@vger.kernel.org
X-Gm-Message-State: AB4q+uF14EFEaAyQpPz4uEeGNEXGvNT50aFtuHoZyC2X7RVYDLmxxbAv
	7ZoEQG1nF/gAOFhBGLnNCQCBgO88WkdY44uRlTJNUHCCgoqgKWvUxVfYD495ouDZlipLLanVwDq
	If3DOEAtKNM0clVEBkRPQRDllXm1Lk5gipUtVV2PtNj+Mp/dRVcDzgIWlwtyqe+rI1EIK
X-Gm-Gg: AZFdTZeUz6A4FA36woJC6g6wHrF5A8O/KUuhgs/svnlCNIyFPDOa49SCgclvrcIjENF
	XglGRI1nCU0z5FeDIJ8fIwFL07C3sw5m9yW2Rhs8sd4vc9gBKg7sWq70up3rl7k2ZRrPQ11rCFo
	cGPRPT8ZUu85GjNh8O/qZoxVE0R9sx/eb+DrxkX0fHWf431CA1vyKVorpwmFmZvfOfI+Jcdydb4
	2e0tTVfM2ZAn5IG6nwM/zbmGpkgOAwNGXKdmKujl3kp6+8xsEz6JUYWh19bP/3vigTzBMnhi6xe
	Ts1W72LzMs5WUmI8qElkjYohbU4i4QdmwubHjC/JBKUGI/EsggDMtegbAyfHn3AgbhTb5tE4N/Y
	S28BumwKcDRFUCEXY4gGGXDS7p610/hCUuC6yxdZ8r20FtmnaaaeThy5pkbwr7JCCgtmJ0doxZB
	Y=
X-Received: by 2002:a05:620a:1a1b:b0:947:7857:bb73 with SMTP id af79cd13be357-9504e48e14emr314676585a.63.1797585011667;
        Fri, 18 Dec 2026 01:10:11 -0800 (PST)
X-Received: by 2002:a05:620a:1a1b:b0:947:7857:bb73 with SMTP id af79cd13be357-9504e48e14emr314669085a.63.1797585010807;
        Fri, 18 Dec 2026 01:10:10 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm31476195e9.0.2026.12.18.01.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:10:09 -0800 (PST)
Date: Fri, 18 Dec 2026 11:10:07 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] clk: qcom: Add Global Clock controller (GCC)
 driver for Camano
Message-ID: <ywr7eu4cgjsfstjijkjpcn25reuv3jf2gfgi5uezhkimyurzsb@uktylbovbuo7>
References: <20261218-camano-clk-v2-0-7c392a88448d@inferno0230.in>
 <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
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
In-Reply-To: <20261218-camano-clk-v2-2-7c392a88448d@inferno0230.in>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX4vLKBg+LvwQk
 F8NCe1ra8ygesn3bvYbO7LIfAHa3VYoRqEQNKgEO4+xLrmDIr4nJV9vC3/TEQS1ezhs5qVD9uu+
 twystgofQVVbPlVrca5+kbojDiOZF0CmOQom1izB7MPtHcsnZuY3XOUkwaWv0SMhLe+4+SQpmi0
 BAH/TD9WAKZ0AomBAPR+N6AVUhUgh73d7Lzyxq01WQ4jfHENBHTMhlXNyeVaHtyeVXjqb7O/DLW
 oDIlY361FWRYvDrKvqbL0xWOcK2Tgh1GkOl+lvst04maAFDxikKsML6i6eG6N0hcpnXyOBB3Luf
 EVyzZF3/5S60G/Hsub1gHuSeh1JxSQvcgOQd0T1pQLwXmVCsvPipw5qbgaQLC7ydPVwfXGwihVe
 Ue4qEyqBPBSXFTB+4fmUGOK94NShmfNbC+Gd3xGsRZrcmX1P144Cyr6yrFW4uG9TDV3TkgqRhW4
 RIOz6cC363KvU/tjs/A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24f874 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ldRzbze1mITh1Iw104YA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: eIvRBAhr47e5CZMFb0bp4QrVDENfZuek
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX8ijUTPNcEHBw
 lX7uZiJNoa3tBdQ+QFgH/HLbaVE6CwLSygCNSBCQt8hXPnh/Loyl7x/3Nn4vsLQzalsp273Rgo/
 2BIYSA5n1edd7+3HbrIJlpU6EVkv2i8=
X-Proofpoint-GUID: eIvRBAhr47e5CZMFb0bp4QrVDENfZuek
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

On 26-12-18 08:43:46, Aditya Choudhury wrote:
> Add support for the global clock controller found on Camano (e.g. SM7550)
> based devices.
> 
> The PCIe GDSCs are not verified, as the only Camano device available for
> testing has no PCIe.

Values are correct, according to internal doc. So you can drop this line
from the commit message.

> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

With the above line dropped, it looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
