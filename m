Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001134;
	b=H2ZVn1X/2JrmepEQn6IRRMDVoQAh3NGdGC+OrUi8MyIlk9rurqWpRVIJxFt5qYhn0fuZ
	 IqpgjPTLwgaZuc1/5nZ8rD7d7XeSt+nlb2JGQcLtxWYVWcPgz4slRHkLAX3yqEH1j0Q5p
	 WoylVqiSvlFha7CdBNt9SYhI/ytcWLQ6nzfT1lR9wZ2t/tu64sZhNKx6kKkL5704H3Ulf
	 FNoCfANOoAMGFFL72SsesqqwQbZshw3gZrZYgOicR4qmC8BILkYVSpjxiLnK5qB8jxLRW
	 3AfauGTMIwltsSZ1ZSGdPb457Fi0QQUDHHVKumGyzDUozSpwR3ge9Exgy4r5Db1FipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
	b=zZn5JwcvyAGzXQa5pL25P+HCr49XdTBqj5iEyN0wrWaVF+BzkkvR3aZwBtLYvF+Tshab
	 hNL++dpCMWzJs67V7lsaRWuwWHXcZzQP0klYAMDvVrssmmwQpL79TZuA3HyFWgLZtldsh
	 iqXD4K2Sbq/SwRT6f0zFxNkB2xZniF7J1aXfuK0diUNDwaBeOZXnpRlRe0uEQWGcZOXND
	 moxpUnUt2HjW/9nHIWLUUb1iwvjst4yUk+PkDQ6+v2shpewqHS/5f0LeoX5wTQxpMBxOW
	 ArHtMVEkITIRyZHuJWKApl33UPdblLt054ZJlLMlLxqRJopca5uu13xU85jFlIq6eJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D207D606A68D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D207D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvenf2837473
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:58:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=d0+qVhZb4dn
	sMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=; b=VKo9NHWC8wKsVfkvCH8JsqIZ8az
	kE1CYXgdbkUNjtnUAvRzzsIpre6x4WwxTiwOcG8MyqANm6wsUGNXI5couGp52aNL
	XhrRPuDI/G0V3xBYJlCA9NWz2glkhYej73hI1c7WMthrkU1U9qmtOgpLXv89NVVJ
	61A4lLmyTvovW2rbApmTk2zvnxQjLVenW8HPcB03InaVanSPs+lSeIzSakSC4+/s
	5l3KXgH5ZJAGqIM+g2UgEFNGc6RgR2SRmjeW9FkfwES2BzuEbpTUm4Zf1OCS2J+R
	0jVWBbk8ZAJYbTDY5cAFw/5Kj/lkimSu/w4hKLmClsU/8sOP+Oz1cgI8g5A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1urpa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:58:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1103262a91.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001129; x=1797605929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=dp+Mcn8B1RnQT63li3/oNt+kxSznRxdk8EnqOieiY8iTbWq9a4vt2eWpS73HWNxSjt
         ZuXVB6C6T8qqHyOfcNqeffylb5cC3wqT5i1bv+YEzmlGrNYOTbqMDkXddnuGW8hJ5NY8
         XjXkgZBO9jAvHQ13Vf4m0s0TxEbe1PIfZoK/uio+eDBORFDDEzRNa5df4aiKFoGr0+N0
         VEW2oPqyAKsl37himkK4go/woYdiytdkR+hXU3qlCymLExxMbXW7gjYO3OTh9xyNya+x
         0vmNX3Dxvn/jNcFaNf5dmxMG3pLxQ2vIKfwapVog/ra+/GiJ0jtR++AV7MEDZQHQlg8k
         fNPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001129; x=1797605929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=t4POULy1IifFWZfI/xLVMxkEPCMWf1rZVLTRCjgc574ZPMUjWfFXedVe/PqKpNKYPy
         gKjvtMHt+XlCODzrlxy77zf+JggAGFVM/ZWRNtMGOVynCNuC50fdOEddWJ20Uj2sRNAr
         ERUVkgZGcCkBCMU9e9EZZtLBJ1xVSXX9ljvaIa219Q5QxoumA5QOdOq3mni99Qhizj8N
         PJg/1sbh7PkxbnR95Chqj4FdzfnNM64AFOEXcArjT75V9MwNOswTbVEIXB9SAMvCJjHF
         Fx6QxU7RnTIdeZdzWZQxJ1iP2fyMx5TmfoITmByTpz/jjtdVSlaNklb1Ups3SVPLiLBG
         KjRQ==
X-Gm-Message-State: AB4q+uGzF5oN89K9kignNxm3plPRJ+eEvumVg9tRFVtVrvqTxA2h/Ua1
	PWlIp/ChQE+gKFP9IQOgMlVktOUmJ8Ul+U5K/FchxQoPXLXoSDJWvnL+v6o3SDDk2fQDf7z8wTu
	E00DGhM0qkqA99/Too+RhpCCGJtr/TrEsBI7B9qPdVlG/xf76Xrf7BbxZAxilafAhBC4a
X-Gm-Gg: AZFdTZc1/QU8T9rN0LZoEeF5zH8L6yb1kXQpA9xhFM8EgC5DbOXRQ8KmWd3bkaWG6Yx
	FW+lCO4kQ637v+0y0grQXlSfvBZshW1NIC+CwPrB7PQyqbf1IDYd7ZzxtD29p8X/8SpZSFLR6bV
	Za8wsDT5yrsrUnB6OKeByYN/wjCaW/fcgeMQ7kuqJnHLwbplF0IH/uMDoYMaNfTAvw7gcLhHr2t
	GLTnT8SVaRS80MahHvcQ9iGfPkCUVmqKffCDL+doj3scl/zhKz2DdEpx5EH5o1+2wAiLViG1raS
	i2mVYgdhY1hI57KgUCsfgbP1k4Zvdp4Aj4lRUCJs5ceMkoX5Z91LCFnhK3GLad9uivGlLhZGuUH
	xaQHtoSQeyrHRjmtKnqY2HGKjdk1UIktI8wyEt7wvzdGPWdINoLsfhko/6++cab1JmCbyHtrg+T
	wkmcySz89ywat1UQ5G+QNG61wEsVTDnrZw1JKLe0MSIPtPDh6wR1P0uXk=
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468853a91.15.1797001128866;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468829a91.15.1797001128323;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2622204a91.2.2026.12.11.06.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Fri, 11 Dec 2026 20:28:41 +0530
Message-ID: <20261211145841.1261977-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
References: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX8WWSkNy+M7St
 POgPG/RIs2Xg9MtX7RzFOT18xpWK4FxZhcfXcoC695hTI53INfm5JX90DOgt5ZWCPj3xmC8u/AU
 7WehKJdyhmkbH3jvYTgzraR232HUvlBK1iMGonRKCE83+EuI3fBwb0okFBvbCwxpRvTydEVgtNH
 FfJoHvZ2JXOrNONyJuNEsaxIG7dTeqKTZCC/SU84ncjBAWSrThepUxtgBT9aHrLEXSU8nzy0nGo
 If/oqdWNBRZTNJUhWyv4WlDvwVMcnfBute+L7F/ItLpyDdmmuXfgm1ejpPAyx8fLdKdxHDTKSbc
 Mp9WBPoU5qhcX+eTjG8FqMbi3d4gGuCg2YGeABsKKcD9atlDB6citMjIOWNuV2nLcVwPAG1kweP
 d5iXw6zqDg8sfToO1NnE2aOio13NW0cUL6HolqeOUKsThFGWFvrzzzieLdSg38zMEykHTJ3/a+p
 EEGISe2ObaCTluFKoPQ==
X-Proofpoint-GUID: n4QQbM9Ac5D6ekxIjTffgPghTfSjw3yp
X-Proofpoint-ORIG-GUID: n4QQbM9Ac5D6ekxIjTffgPghTfSjw3yp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX6pZGImm3hffd
 lB3Fdd6J21zRqs+cJhJBCmcDB+fyrZNwVZ+/PVA5qr5cuJbZpaBU6yUDhGs9wNlOIYeUPjb4waX
 QoE2fAqbo8ddClC7L+HpvXkb1zk4OzY=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c0fad cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lyWWFILrSlIJG-8nHvwA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v3, please drop this one:
https://lore.kernel.org/r/0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com

Yadu
