Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252053;
	b=B6UbtC4BfwCFq39tOdLZ+HYAVWc+LFKm4ZkQL5mv1Z4Oc6aHhCw6/1XfWUL0KKdDEdrt
	 UsqcDn50b7SVXrPlAJFEOHAa8OyChjJ1ePhRdgC65S2S9sbrV5uQV9dET0nYa+SYlEha4
	 +UMnHVGV4COYocgkvQRJctzWguKZhtuG98/JkaG5nYwnt4sHSS0yP8n3NVTE37JTLFOcX
	 +0bBkR6nyrzPY2sVr4cMhqYqcOj1S5/051A9PdcwMknZKypmt1k8uQAM3D626NnNJLM6K
	 v24XswTqCLjeBd+gA/K1N+8HO//SpTNDIlUhsiZyKKT0duG8SkMe0MlfVRKkfiVXBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
	b=et60y8o6fGEZhpDNLdFN8Lo7+vrsrLBeVk8sSgrkVDFXqmUyKtB+tNpcNtIu5BSYuemf
	 hCuSlSMueqEVMwx3IA/lp2xmV2ZQ3uchYYW2GVqdI4KZsKN1vZvQVnyKIIIfZg+wZz9y8
	 mzW+qP68uETbvK819Ez6XbOWF91p4B0CyK/V5zpPK0qBkkNnHnixUFdwKyNLhltt/Tsf7
	 LV8oWgTTRXNs4V1+SYttV7U6E1YBjac1TUyzbMs20ku0cbtitPv9IDt97OOLcsStq38AL
	 Xkp/RdQa48GMbIPCLw/zonjKjMtdT+97dBtGtBQ9Yt/bW44NIWGpWfgcpsCNKVtUotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6YyFUA4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgPn68PB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CE8606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CE8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6YyFUA4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgPn68PB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHNGG3927327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:40:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2cIKu2w8otl3iIvpWlBHpbN4
	c4fwTDRkzOoz8wtCzGo=; b=W6YyFUA4sk6mtEotTex8vDZoYRxXQDdIhHCyzz0z
	OzOQ0qra7GMYBnVsWltJYsp5uJWLq/HqRoirAzwLCMxnBBLPxKIAvEzCXjWxhk16
	nT21FYgl2IDIlSJsLpG7lGAt9LqZHT87ywtgdURf4/FWrhrgrEy7oGxugK/Vac90
	/vWpMq0onvpYX785icOvbz/hUSpGzLzWYuhGsurU50yw9Hm5eQH9xwA93+grNO3j
	etCs+nr0ro9IZxEh4Zv0ZdZRQKxyVMK/8fDWSP5xOFG/ntwrtazPz8HCFFuEtF4e
	NZyiGT0HjhvDqIs6ftyYR1h2gSmjuvys0jG8KKdDZ3UAKw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgga1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:40:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f803d850aso21504501cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252052; x=1797856852; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
        b=ZgPn68PB6u4T9NDY3kW58HFDosP/Es2lzEKD5e92pMdZVQJwh5Qo6YVym9eFjvWOpx
         JN5fGqwoXPKkGJDMXw2wouZYy5CRiGufceBCJqaxyd4LQF7jkGEB4p6dgzGVvjPf/VAM
         6EoczzoWVFNkyUgf9MDqxJfCnuADEm22ZoVjc7nGAalnRwmWC+fv/fApyCrq3ZeWnyEQ
         srr707ZmMoaK3ixOvFlDjsxPTrRmMI4boDXxGg2smPlgHofCSy0wFjQzWmuY+xKqzhRa
         bKNM7l6eIC9T/1Rd+1QzxN0RP0BRCUj729kepoZ2VubwPaXJPSgLnu/NgOl2N9mCBcVm
         rRbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252052; x=1797856852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2cIKu2w8otl3iIvpWlBHpbN4c4fwTDRkzOoz8wtCzGo=;
        b=HFKndwbGAZr2GhzayNdraT9j6t4faY8qENXhb/fw6heTQWhxlat719trbtztepBffs
         VE1tIMSrDyaYZXPn7yyIUFKM+irFi7MosGnDpmeYZB9K1LM+hdIH+urvluINj844x7jV
         DyV5H9osxFfvuZKRbFSGkq/uhB4QqqCBLCx8coRpL99Yh5YIY51puMz8o4hOaqfQi4Bc
         SzNHc6K4c3Z89T08CtmixW4u8MRSbBlxXjd/i13xi+04ktqxiXl3RVKCfMCMWZJOqwd8
         wYDXzmQ9xUEVaG9zgso7SFTvK1bU95lRby/QnEeJmd0GeWIFAo+/hZSrV8SNjLQYgurw
         /2oA==
X-Forwarded-Encrypted: i=1; AL+hErEovXvKIggT0T6Vv0RDCEeF8KU7CpzU7yLeaizV3vZF29pBOgZbhO7U60N808VVJqDh8trPw1GVeNnx+yLB@vger.kernel.org
X-Gm-Message-State: APuU4Z95yKzNqApTjA22Vy6JTphuUpG6+cTRe2wzEd2IgJARu1sRdTo6
	0/8yYJaBHO1gc1KEwy5k1MlQgSIpGzZ1biM2mtgoSInvFhdrhEZAyIHHjt7oQ54JUPyWIyTJGf/
	fdzsG0iXaU1qQ0shZwh1wiWZOGjLf8nUFuuspOliRDr20iQJdkkSTysIpXew8D9gw876B
X-Gm-Gg: AZFdTZfTiBz7I2pbPinH9npxYgz15q8BPnxgokuqA9v44Iu37J2aPs/V7gux0o4zjsw
	m8lMldK6gtNogDzOnG1X7AWvKlofdnKRZsR3g7PXnIHSuKWEBjOLfo+Q+AbQvM1YM9bZ1Rh9wc0
	zJ9eODZMtlvg37ThDa03K0aNcxTrr0CfJAxfCjRlrNWN9aXBJ0rid9u5tPDYFiElE6J3oHb0qsk
	vjDezRUN322gePEFyowTUbEgDZ2lQk22JOHVbZC2Zcz0jLbQ3ljbohLdyjoDA61S/1PLq1EMk2t
	zQlYk1o+1ZEH7x/18nNlS2StE1e++r0L01WhDVrMDEunYYSZP+blqCJAaNFwUYIlufJaAPQuMwZ
	Usw5i2kFq1iMQDy3D3lVSdlqFcGCPTl6T3CD8sAwUR6Vmk4x+wzlWzI9RHMxKe6yLrRgmCQOJ9A
	==
X-Received: by 2002:a05:622a:553:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-55ea9db5a10mr120434461cf.73.1797252051315;
        Mon, 14 Dec 2026 04:40:51 -0800 (PST)
X-Received: by 2002:a05:622a:553:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-55ea9db5a10mr120434001cf.73.1797252050625;
        Mon, 14 Dec 2026 04:40:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181af6csm168294066b.85.2026.12.14.04.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:40:50 -0800 (PST)
Date: Mon, 14 Dec 2026 14:40:47 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Link fuel gauge to
 charger
Message-ID: <v7xcnji4aimatnvfdv4hjtvrpbjtpn7az322af3j53rhmfohxl@wbhczixuj5qs>
References: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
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
In-Reply-To: <20261212-oneplus-link-bq-fg-v1-1-e76962a874f0@ixit.cz>
X-Proofpoint-GUID: bsyRsneFAe8wYDs0wffOJqd7aDD-7mTH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX68WOPitLEm93
 Yk8Znfxhh7Qt+KteIOi21FDJrAPi4Eox3DzLmiw4LACpZET9es7R7f+/K2Sxu3M2f/DiTWbRk/5
 qteGt4J6etqPSLQ/daYmW0vHhHvRo9AUTy6cct3bvYjaUz3zIo/c32XYQtNCGMWAZcOimhLx0+/
 vxkCq9wtvZ57dHcU/DPEGL0lgaFbt9e/JdcfzzkwtQmLvvE0S55FQttHMVhFzsDgmyreAYBA9Xz
 BbI9p+gVs7ULdJ9dBv+Lc9VeCNUFNokVRnFoiMIqE9Uyc+o82SztpE+5+l4N/UUX0i9YnxmLQu1
 ogYrp6xFhfcZJrVuZza8gCqzTfdxdQjGngnw1axSb+dD9i2xMQYNfiRn+M1NkRlhbgbBzJInl3q
 mB5pIDM/8gOdBzWs3v7Npsw+hMXH6tCj3AtgJQPTpI/+/lwUhbrddzjsVwqjNSohtobCaBTfVP0
 f+iESv/HiSV133zu1zQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fe3d4 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=h__SCRM5TUCB95uG5kMA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: bsyRsneFAe8wYDs0wffOJqd7aDD-7mTH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX5F/BHVvsg+xg
 qJ6YedgVZD7q/UBtQYm0p8CheuB6BhKU5lhnzSgAZUuXHqKhV6G2tgKA9zKf6T6l+L4tQvoDnMG
 t4spoNHa+Crj34q2HdDhwS+lTkk2K5E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-12 23:43:16, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Reference charger on the bq27441 fuel gauge node so OnePlus 6 / 6T
> receive external power change notifications from the charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
